-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31629407, "Magical Musketeer Starfire", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Spell/Trap Card is activated in this card's column (except during the Damage Step): You can Special Summon 1 Level 4 or lower \"Magical Musket\" monster from your Deck in Defense Position, except \"Magical Musketeer Starfire\".",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "magical musket" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
