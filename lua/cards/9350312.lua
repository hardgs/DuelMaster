-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9350312, "Vernusylph of the Flourishing Hills", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Vernusylph\" monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card, and 1 monster or \"Vernusylph\" card; add 1 \"Vernusylph\" card from your Deck to your hand, except \"Vernusylph of the Flourishing Hills\", then you can Special Summon 1 EARTH monster from your GY, also you cannot activate non-EARTH monster effects for the rest of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vernusylph" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
