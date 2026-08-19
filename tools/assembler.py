import sys


OPCODES = {
    "ADD":   0x0,
    "SUB":   0x1,
    "AND":   0x2,
    "OR":    0x3,
    "XOR":   0x4,
    "LDI":   0x5,
    "LOAD":  0x6,
    "STORE": 0x7,
    "BEQ":   0x8,
    "JMP":   0x9,
    "HALT":  0xA,
    "NOP":   0xB,
}


def reg_number(text):
    text = text.lower()

    if not text.startswith("r"):
        raise ValueError(f"Register bekleniyordu: {text}")

    number = int(text[1:])

    if number < 0 or number > 7:
        raise ValueError(f"Register r0-r7 arasinda olmali: {text}")

    return number


def number_or_label(text, labels):
    if text in labels:
        return labels[text]

    return int(text, 0)


def clean_line(line):
    line = line.split(";")[0]
    line = line.split("#")[0]
    line = line.replace(",", " ")

    return line.strip()


def first_pass(lines):
    labels = {}
    pc = 0

    for raw_line in lines:
        line = clean_line(raw_line)

        if not line:
            continue

        if line.endswith(":"):
            label = line[:-1].strip()

            if label in labels:
                raise ValueError(f"Ayni label iki kere tanimlanmis: {label}")

            labels[label] = pc
            continue

        pc += 1

    return labels


def assemble_instruction(line, labels):
    line = clean_line(line)

    line = line.replace("[", "")
    line = line.replace("]", "")

    parts = line.split()

    op = parts[0].upper()

    if op not in OPCODES:
        raise ValueError(f"Bilinmeyen instruction: {op}")

    opcode = OPCODES[op]

    if op in ("ADD", "SUB", "AND", "OR", "XOR"):
        rd  = reg_number(parts[1])
        rs1 = reg_number(parts[2])
        rs2 = reg_number(parts[3])

        instruction = (
            (opcode << 12)
            | (rd << 9)
            | (rs1 << 6)
            | (rs2 << 3)
        )

    elif op == "LDI":
        rd = reg_number(parts[1])
        imm = int(parts[2], 0)

        if imm < 0 or imm > 255:
            raise ValueError("LDI immediate 0-255 arasinda olmali")

        instruction = (
            (opcode << 12)
            | (rd << 9)
            | (imm << 1)
        )

    elif op == "LOAD":
        rd  = reg_number(parts[1])
        rs1 = reg_number(parts[2])

        instruction = (
            (opcode << 12)
            | (rd << 9)
            | (rs1 << 6)
        )

    elif op == "STORE":
        rs2 = reg_number(parts[1])
        rs1 = reg_number(parts[2])

        instruction = (
            (opcode << 12)
            | (rs1 << 6)
            | (rs2 << 3)
        )

    elif op == "BEQ":
        rs1 = reg_number(parts[1])
        rs2 = reg_number(parts[2])
        target = number_or_label(parts[3], labels)

        if target < 0 or target > 63:
            raise ValueError("BEQ target 0-63 arasinda olmali")

        instruction = (
            (opcode << 12)
            | (rs1 << 9)
            | (rs2 << 6)
            | target
        )

    elif op == "JMP":
        target = number_or_label(parts[1], labels)

        if target < 0 or target > 255:
            raise ValueError("JMP target 0-255 arasinda olmali")

        instruction = (
            (opcode << 12)
            | (target << 4)
        )

    elif op == "HALT":
        instruction = opcode << 12

    elif op == "NOP":
        instruction = opcode << 12

    return instruction


def main():
    if len(sys.argv) != 3:
        print("Kullanim:")
        print("python3 tools/assembler.py program.asm program.mem")
        sys.exit(1)

    input_file = sys.argv[1]
    output_file = sys.argv[2]

    with open(input_file, "r") as f:
        lines = f.readlines()

    labels = first_pass(lines)

    machine_code = []

    for raw_line in lines:
        line = clean_line(raw_line)

        if not line:
            continue

        if line.endswith(":"):
            continue

        instruction = assemble_instruction(line, labels)
        machine_code.append(instruction)

    with open(output_file, "w") as f:
        for instruction in machine_code:
            f.write(f"{instruction:04X}\n")

    print(f"Assembled {len(machine_code)} instructions -> {output_file}")


if __name__ == "__main__":
    main()
