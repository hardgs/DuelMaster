-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8165596, "Number 90: Galaxy-Eyes Photon Lord", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "If this card has a \"Photon\" card as material, it cannot be destroyed by card effects. You can only use each of the following effects of \"Number 90: Galaxy-Eyes Photon Lord\" once per turn.\n\u{25cf} When an opponent's monster activates its effect (Quick Effect): You can detach 1 material from this card; nega",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
