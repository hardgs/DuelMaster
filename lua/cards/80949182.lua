-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80949182, "Battlewasp - Hama the Conquering Bow", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card was Synchro Summoned using a Synchro Monster as material, it can make a second attack during each Battle Phase. You can only use each of the following effects of \"Battlewasp - Hama the Conquering Bow\" once per turn.\n\u{25cf} When this card inflicts battle damage to your opponent: You can make ",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
