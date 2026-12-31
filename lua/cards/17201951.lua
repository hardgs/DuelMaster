-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17201951, "Full-Speed Warrior", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters you control that mention \"Junk Warrior\", or are a Synchro Monster with \"Warrior\" in their original name, gain 900 ATK during your Battle Phase only.",
    stat = { atk = 900 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "junk warrior", "warrior" }, race = "Warrior", kind = "monster", isSynchro = true }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Junk Synchron\" or 1 Spell/Trap that mentions \"Junk Warrior\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "junk synchron", "junk warrior" }, race = "Warrior", kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
