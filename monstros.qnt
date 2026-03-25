module monstros {
    
    type Role = Mago | Cacador | Druida| Monstro
    type Status = Paralisado | Cego | Normal
    type Creature = {
        role: Role,
        hp: int,
        status: Status,
        initiative: int,
        threat: int
    }

    // Variáveis iniciais
    val creatures: Set[Creature] = Set(
        {role: "Monstro", hp: 100, status: "Normal", threat: 3},
        {role: "Mago", hp: 20, status: "Normal", threat: 2},
        {role: "Caçador", hp: 20, status: "Normal", threat: 2},
        {role: "Druida", hp: 20, status: "Normal", threat: 2}
    )         

    val turn: int = 1
    val lastTurnActions: List[string] = []

    // Funções de Ações Específicas

    def attack(attacker: Creature, target: Creature): (Creature, string) =
    if attacker.role == "Monstro" then
        let damage = if turn == 1 then 10 else 20
        let newHP = max(target.hp - damage, 0)
        (target with { hp: newHP }, "Monstro atacou causando " + toString(damage) + " de dano")
    else
        let damage = 10
        let newHP = max(target.hp - damage, 0)
        (target with { hp: newHP }, attacker.role + " atacou causando " + toString(damage) + " de dano")

    def paralyze(attacker: Creature, target: Creature): (Creature, string) =
    if attacker.role == "Monstro" and target.status == "Normal" then
        (target with { status: "Paralisado" }, "Monstro paralisou " + target.role)
    else
        (target, "")

    def blind(attacker: Creature, target: Creature): (Creature, string) =
    if attacker.role == "Caçador" and target.role == "Monstro" then
        (target with { status: "Cego" }, "Caçador cegou o Monstro")
    else
        (target, "")

    def wildShape(attacker: Creature): (Creature, string) =
    if attacker.role == "Druida" then
        let bearHP = 60
        (attacker with { hp: bearHP, threat: 5 }, "Druida se transformou em Urso")
    else
        (attacker, "")

    def illusion(attacker: Creature): (Creature, string) =
    if attacker.role == "Mago" then
        (attacker with { threat: 5 }, "Mago criou uma ilusão de ovelha")
    else
        (attacker, "")

    var creatures: Set[Creature] = {
    {role: "Monstro", hp: 100, status: "Normal", initiative: random(1, 20), threat: 3},
    {role: "Monstro", hp: 100, status: "Normal", initiative: random(1, 20), threat: 3},
    {role: "Mago", hp: 20, status: "Normal", initiative: random(1, 20), threat: 2},
    {role: "Caçador", hp: 20, status: "Normal", initiative: random(1, 20), threat: 2},
    {role: "Druida", hp: 20, status: "Normal", initiative: random(1, 20), threat: 2}
    }

    def executeTurn(creature: Creature): (Creature, string) =
    match creature.role {
        "Monstro" =>
        if creature.status == "Cego" then
            (creature with { status: "Normal" }, "Monstro está cego e não causou dano")
        else if any(c in creatures | c.role != "Monstro" and c.status == "Normal") then
            let target = max(c in creatures | c.role != "Monstro" and c.status == "Normal") by threat
            attack(creature, target)
        else
            paralyze(creature, max(c in creatures | c.role != "Monstro"))
        "Mago" =>
        if turn % 3 == 0 then
            illusion(creature)
        else
            let target = max(c in creatures | c.role == "Monstro") by initiative
            attack(creature, target)
        "Caçador" =>
        let target = max(c in creatures | c.role == "Monstro") by initiative
        if target.status == "Normal" then
            blind(creature, target)
        else
            attack(creature, target)
        "Druida" =>
        if turn % 2 == 0 then
            wildShape(creature)
        else
            let target = max(c in creatures | c.role == "Monstro") by initiative
            attack(creature, target)
    }
}
// Chamadas de executeTurn para cada monstro no loop principal ou funcao de simulacao