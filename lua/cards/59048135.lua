-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59048135, "Augmented Heraldry", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Psychic-Type Xyz Monsters on the field cannot be targeted by Spell/Trap effects.",
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return kit.matches({ race = "Psychic", kind = "monster", isXyz = true }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 \"Heraldic Beast\" monster; add 1 \"Heraldry\" Spell/Trap Card from your Deck to your hand, except \"Augmented Heraldry\". You cannot Normal or Special Summon monsters during the turn you activate this effect, except Psychic-Type Xyz Monsters and \"Heraldic Beast\" monsters ",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "heraldic beast" }, race = "Beast", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "heraldry" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "heraldic beast" }, race = "Beast", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
