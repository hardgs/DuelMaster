-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81519836, "Vernusylph of the Misting Seedlings", function(c)
  c:continuous{
    range = { "monster" },
    description = "All monsters on the field lose 600 ATK, except \"Vernusylph\" monsters.",
    stat = { atk = -600 },
    appliesTo = function(g, t) return kit.matches({ names = { "vernusylph" }, kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card, and 1 monster or 1 \"Vernusylph\" card; you cannot activate non-EARTH monster effects for the rest of this turn, also add 1 EARTH Fairy monster from your Deck to your hand, except \"Vernusylph of the Misting Seedlings\", then you can Special Summon 1 EARTH monster from your GY",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fairy", attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
