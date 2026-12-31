-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18096222, "Gemini Booster", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip this card to a Gemini monster you control as an Equip Card. It gains 700 ATK.",
    stat = { atk = 700 },
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed while equipped and sent to the Graveyard, select 1 face-up Gemini monster and treat it as an Effect Monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
