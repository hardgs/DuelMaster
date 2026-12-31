-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31175914, "Attack Gainer", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the Graveyard as a Synchro Material Monster, select 1 face-up monster your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
