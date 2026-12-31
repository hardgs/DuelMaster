-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91668078, "In Papa's Footsteps", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "sent_to_grave",
    mandatory = true,
    description = "If a card(s) is sent to the GY, except \"In Papa's Footsteps\": Banish up to 5 cards from your GY, face-down, then if 7 or more of your cards are currently banished face-down, your opponent banishes as many cards as possible from their GY (max. 5) face-down.",
    condition = function(g) return true end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = {}, n = { min = 1, max = 5 } } })
    end,
  }
end)
