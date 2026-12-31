-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26722601, "Steelswarm Gatekeeper", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If a \"Steelswarm\" monster is Tribute Summoned face-up while this card is face-up on the field, you can Normal Summon or Set 1 monster in addition to your Normal Summon or Set that turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
