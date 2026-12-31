-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68246154, "Magical Musketeer Doc", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Spell/Trap Card is activated in this card's column: You can add 1 \"Magical Musket\" card from your GY to your hand, but not a card with the same name as that activated card.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "magical musket" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
