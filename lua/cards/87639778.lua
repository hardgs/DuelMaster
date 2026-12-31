-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87639778, "Harpie's Feather Storm", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card in its owner's Spell & Trap Zone is destroyed by an opponent's card effect: You can add 1 \"Harpie's Feather Duster\" from your Deck or GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "harpie's feather duster" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
