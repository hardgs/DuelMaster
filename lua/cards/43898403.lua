-- GENERATED from src/game/scripts/gen/43898403.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(43898403, "Twin Twisters", function(c)
  c:activate{
    speed = 1,
    description = "Target up to 2 Spell/Traps on the field; destroy them.",
    condition = function(g) return (#g:spellTraps("both") > 0) end,
    operation = function(g)
      local pool = g:spellTraps("both")
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 2, title = "Destroy Spell/Traps (max 2)" })
      if truthy(#ts) then
        g:destroy(ts)
      end
    end,
  }
end)
