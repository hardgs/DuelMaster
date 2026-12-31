-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96915510, "Crealtar, the Impcantation Originator", function(c)
  c:quick{
    range = { "hand", "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can reveal this card in your hand; discard 1 card, then Special Summon \"Impcantation\" monsters from your GY whose total Levels equal 10, but shuffle them into the Deck during the End Phase.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "impcantation" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Non-Ritual \"Impcantation\" monsters you control gain 2000 ATK, but their effects are negated.",
    stat = { atk = 2000 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "impcantation" }, kind = "monster", notRitual = true }, t, g) end,
  }
end)
