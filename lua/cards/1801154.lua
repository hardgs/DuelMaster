-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1801154, "Centrifugal Field", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "summoned",
    description = "When a Fusion Monster(s) is destroyed by a card effect and sent to the Graveyard: Its owner targets 1 Fusion Material Monster in their Graveyard that is listed on that Fusion Monster; that player Special Summons that target.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
