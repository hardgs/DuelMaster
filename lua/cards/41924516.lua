-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41924516, "Silvera, Wolf Tamer of the White Forest", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can change all face-up monsters your opponent controls to face-down Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Illusion and Spellcaster Synchro Monsters you control gain 500 ATK, also if they attack a Defense Position monster, inflict double piercing battle damage to your opponent.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Spellcaster", kind = "monster", isSynchro = true }, t, g) end,
  }
end)
