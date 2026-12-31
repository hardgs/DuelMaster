// GENERATED from 86605184.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(86605184, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is sent to the GY as material for the Link Summon of a Cyberse monster: You can Special Summon this card, but banish it when it leaves the field.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? (g.freeMonsterZones(g.player) > 0) : $0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When an attack is declared involving your Link Monster and an opponent's Link Monster: You can banish this card from your GY; negate that attack, and if you do, until the end of this turn, the original ATK of that opponent's monster becomes 0, also it is unaffected by other card effects, except its ",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Firewall Guardian" });
