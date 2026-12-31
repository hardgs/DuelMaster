-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63166095, "Sky Striker Mobilize - Engage!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control no monsters in your Main Monster Zone: Add 1 \"Sky Striker\" card from your Deck to your hand, except \"Sky Striker Mobilize - Engage!\", then, if you have 3 or more Spells in your GY, you can draw 1 card.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sky striker" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
