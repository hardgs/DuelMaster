-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31480215, "Mecha Phantom Beast Warbluran", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is sent to the Graveyard for the Synchro Summon of a Machine-Type monster: Special Summon 1 \"Mecha Phantom Beast Token\" (Machine-Type/WIND/Level 3/ATK 0/DEF 0), also, for the rest of this turn, you cannot Special Summon any other monsters, except WIND monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mecha phantom beast token" }, race = "Beast", attribute = "WIND", kind = "monster", level = 3, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control a Token, this card cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can Tribute 1 other \"Mecha Phantom Beast\" monster; increase this card's Level by 1.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "mecha phantom beast" }, race = "Beast", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
