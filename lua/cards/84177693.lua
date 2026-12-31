-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84177693, "Radiant Jeral", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent to the Graveyard (except if destroyed by battle), gain 1000 Life Points if \"The Sanctuary in the Sky\" is on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "heal", n = 1000, who = "me" })
    end,
  }
end)
