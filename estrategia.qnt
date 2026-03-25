module estrategia {
    import basicSpells.* from "spells/basicSpells"

    type Role = Mago | Cacador | Druida | Monstro | Urso | Ovelha
    type Status = Paralisado | Morto | Normal | Cego 

    type Criatura = {
        role: Role,
        hp: int,
        status: Status,
        initiative: int,
        threat: int
    }

    pure val CRIATURAS = Set(
        {role: Monstro, hp: 100, status: Normal, threat: 3},
        {role: Mago, hp: 20, status: Normal, threat: 2},
        {role: Cacador, hp: 20, status: Normal, threat: 2},
        {role: Druida, hp: 20, status: Normal, threat: 2}
    )

    def setInitiative(creature: Criatura, initiative: int): Criatura = {
        {
            role: creature.role,
            hp: creature.hp,
            status: creature.status,
            initiative: initiative,
            threat: creature.threat
        }
    }

    var round: int

    action init = {

        nondet d20_mago = 1.to(20).oneOf()
        nondet d20_druida = 1.to(20).oneOf()
        nondet d20_cacador = 1.to(20).oneOf()
        nondet d20_monstro = 1.to(20).oneOf()
        
        def initiativeAux(creature: Criatura): Criatura = {
            if (creature.class == Mago) creature.setInitiative(wizardRoll) else
            if (creature.class == Hunter) creature.setInitiative(hunterRoll) else
            if (creature.class == Druid) creature.setInitiative(druidRoll) else
            creature.setInitiative(monsterRoll)
        }

        all {
            creatures' = CREATURES.map(initiativeAux),
            turn' = 0,
            lastMove' = None
        }
    }
}



    //action step = {
      //  val attackers_by_initiative = criaturas.values().toList((p1, p2) => intCompare(p2.initiative, p1.initiative))
       // val attacker = attackers_by_initiative[round % criaturas.keys().size()]
        //val receiver =  criaturas.values().filter(p => attacker != p).oneOf()
        //all {
          //  attack(attacker, receiver),
            //round' = round + 1,
       // }
    //}

   // action attack(attacker: Criatura, target: Criatura): bool = {
     //   all {
       //     attacker != target,
         //   attacker.hp > 0,
          //  target.hp > 0,
            //if (damage_modifier(attacker, target) == SuperEffective) {
              //  attacker.elemental_attack(target)
            //} else {
              //  attacker.tackle(target)
            //}
        //}
    //}

   // action paralyze(attacker: Criatura, target: Criatura): bool = {
     //   if (attacker.role == Monstro and target.status == Normal) {
       //     target.status = Paralisado
        //}
    //}
        
    //action blind(attacker: Criatura, target: Criatura): bool = {
      //  if (attacker.role == Cacador and target.role == Monstro) {
        //    if (target.status != Cego) {
          //      target.status = Cego
           // }
           // else{

            //}
        //}     
        //else {
            
        //}
    //}

    //action wildShape(attacker: Criatura): bool = {
      //  if (attacker.role == Urso) {
        //    attacker.hp = 60
          //  attacker.threat = 
        //}
        //else{

        //}
            
    //}

   // action illusion(attacker: Criatura): bool = {
     //   if (attacker.role == Ovelha){
       //     attacker.threat 
        //}
        //else{

        //}
    //}

    //def strategicExecuteTurn(creature: Criatura): (Criatura, string) =
      //  match creature.role {
        //    "Mago" => illusion(creature)
         //   "Cacador" => let target = max(c in creatures | c.role == "Monstro") by initiative
           //             blind(creature, target)
            //"Druida" => wildShape(creature)
            //"Monstro" => executeTurn(creature)
        //}
        

