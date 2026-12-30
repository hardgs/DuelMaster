-- GENERATED from src/game/scripts/gen/45939841.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(45939841, "Twister", function(c)
  c:activate{
    speed = 1,
    description = "Pay 500 LP, then Target 1 Spell/Trap on the field; destroy it.",
    condition = function(g) return ((g:lp(g.player) > 500) and (#g:spellTraps("both") > 0)) end,
    cost = function(g)
      g:damage(g.player, 500, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:spellTraps("both")
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Destroy Spell/Trap" })
      if truthy(#ts) then
        g:destroy(ts)
      end
    end,
  }
end)
