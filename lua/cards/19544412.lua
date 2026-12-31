-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19544412, "Ring Announcer", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Battlin' Boxing\" card.)\nSpecial Summon 1 \"Battlin' Boxer\" monster from your hand, then you can destroy Spells/Traps on the field, up to the number of Xyz Monsters you control.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "battlin' boxer" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
