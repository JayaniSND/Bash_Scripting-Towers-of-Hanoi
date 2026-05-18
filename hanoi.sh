def hanoi(num_disks, src_peg, dst_peg, middle_peg, moves):
    #base case
    if num_disks == 0:
        return
    #recursion (calls itself: hanoi)
    hanoi(num_disks - 1, src_peg, middle_peg, dst_peg, moves)
    moves.append((src_peg, dst_peg))
    hanoi(num_disks - 1, middle_peg, dst_peg, src_peg, moves)

def init_pegs(num_disks):
    return {
        'A': list(range(num_disks, 0, -1)),
        'B': [],
        'C': []
        }

def execute_moves(pegs, moves):
    #iterates with a for loop
    for step, (src_peg, dst_peg) in enumerate(moves, start=1):
        disk = pegs[src_peg].pop()
        pegs[dst_peg].append(disk)
        print(f"Step {step}: disk {disk}  {src_peg} → {dst_peg}   | A:{pegs['A']} B:{pegs['B']} C:{pegs['C']}")

def solve(num_disks):
    pegs = init_pegs(num_disks)
    moves = []
    hanoi(num_disks, 'A', 'C', 'B', moves)
    execute_moves(pegs, moves)

solve(3)