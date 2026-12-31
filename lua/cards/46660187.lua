-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46660187, "War Rock Big Blow", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if a face-up \"War Rock\" monster(s) you control leaves the field by an opponent's card effect: Destroy up to 2 cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 2 } } })
    end,
  }
end)
