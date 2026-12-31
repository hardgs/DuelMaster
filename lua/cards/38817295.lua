-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38817295, "Ultimate Sky", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls more monsters than you do: Activate 1 of these effects (but you can only use each effect of \"Ultimate Sky\" once per turn); \u{25cf} Target face-up cards on the field up to the number of face-up monsters your opponent controls and pay 800 LP for each target; negate their effects un",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
