param(
    [string]$Source = "examples/hello.asm",
    [string]$Name = "hello",
    [string]$OutputDir = "output"
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$outRoot = Join-Path $root $OutputDir
$binDir = Join-Path $outRoot "bin"
$srcDir = Join-Path $outRoot "src\$Name-exe"
$exeDir = Join-Path $outRoot "exe"
$comPath = Join-Path $binDir "$Name.com"
$sourcePath = Join-Path $root $Source

Push-Location $root
try {
    New-Item -ItemType Directory -Force -Path $binDir, $srcDir, $exeDir | Out-Null

    node tools/asm8080.js $Source $comPath

    $bytes = [System.IO.File]::ReadAllBytes($comPath)
    $byteText = ($bytes | ForEach-Object { "0x{0:X2}" -f $_ }) -join ", "
    $safeName = ($Name -replace '[^A-Za-z0-9_]', '_')

    $csproj = @"
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
    <ImplicitUsings>disable</ImplicitUsings>
    <Nullable>enable</Nullable>
    <AssemblyName>$safeName</AssemblyName>
  </PropertyGroup>
</Project>
"@

    $program = @"
using System;
using System.Text;

internal static class Program
{
    private static readonly byte[] ComProgram = new byte[] { $byteText };
    private static readonly byte[] Memory = new byte[0x10000];
    private static int A, B, C, D, E, H, L;
    private static int SP = 0xFFFE;
    private static int PC = 0x0100;
    private static bool Halted;
    private static string Input = "A";
    private static int InputOffset;
    private static readonly StringBuilder Output = new();

    private static int Main(string[] args)
    {
        if (args.Length > 0)
            Input = args[0];

        Array.Copy(ComProgram, 0, Memory, 0x0100, ComProgram.Length);

        for (var steps = 0; !Halted && steps < 100000; steps++)
            Step();

        Console.Write(Output.ToString());
        return 0;
    }

    private static int Word(int address) => Memory[address] | (Memory[(address + 1) & 0xFFFF] << 8);
    private static int DE() => (D << 8) | E;

    private static int ReadReg(int index) => index switch
    {
        0 => B,
        1 => C,
        2 => D,
        3 => E,
        4 => H,
        5 => L,
        6 => Memory[(H << 8) | L],
        7 => A,
        _ => 0
    };

    private static void WriteReg(int index, int value)
    {
        value &= 0xFF;
        switch (index)
        {
            case 0: B = value; break;
            case 1: C = value; break;
            case 2: D = value; break;
            case 3: E = value; break;
            case 4: H = value; break;
            case 5: L = value; break;
            case 6: Memory[(H << 8) | L] = (byte)value; break;
            case 7: A = value; break;
        }
    }

    private static void Bdos()
    {
        switch (C)
        {
            case 0x00:
                Halted = true;
                return;
            case 0x01:
                A = InputOffset < Input.Length ? Input[InputOffset++] & 0xFF : 0x0D;
                return;
            case 0x02:
                Output.Append((char)E);
                return;
            case 0x09:
                for (var addr = DE(); Memory[addr] != 0x24; addr = (addr + 1) & 0xFFFF)
                    Output.Append((char)Memory[addr]);
                return;
            default:
                throw new InvalidOperationException($"Unsupported BDOS function 0x{C:X2}");
        }
    }

    private static void Step()
    {
        var pc = PC;
        var op = Memory[PC++];

        if (op == 0x00)
            return;
        if (op == 0x76)
        {
            Halted = true;
            return;
        }
        if ((op & 0xC0) == 0x40)
        {
            WriteReg((op >> 3) & 7, ReadReg(op & 7));
            return;
        }
        if ((op & 0xC7) == 0x06)
        {
            WriteReg((op >> 3) & 7, Memory[PC++]);
            return;
        }
        if ((op & 0xCF) == 0x01)
        {
            var value = Word(PC);
            PC = (PC + 2) & 0xFFFF;
            switch ((op >> 4) & 3)
            {
                case 0: B = value >> 8; C = value & 0xFF; break;
                case 1: D = value >> 8; E = value & 0xFF; break;
                case 2: H = value >> 8; L = value & 0xFF; break;
                case 3: SP = value; break;
            }
            return;
        }
        if (op == 0xCD)
        {
            var target = Word(PC);
            PC = (PC + 2) & 0xFFFF;
            if (target == 0x0005)
            {
                Bdos();
                return;
            }
            throw new InvalidOperationException($"Unsupported CALL target 0x{target:X4}");
        }

        throw new InvalidOperationException($"Unsupported opcode 0x{op:X2} at 0x{pc:X4}");
    }
}
"@

    Set-Content -Encoding ASCII -Path (Join-Path $srcDir "$safeName.csproj") -Value $csproj
    Set-Content -Encoding ASCII -Path (Join-Path $srcDir "Program.cs") -Value $program

    dotnet publish $srcDir -c Release -o $exeDir --nologo

    Get-ChildItem $exeDir -File | Select-Object FullName, Length
}
finally {
    Pop-Location
}
