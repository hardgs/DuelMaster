// GENERATED from 84851250.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(84851250, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control no monsters, or all monsters you control are \"Windwitch\" monsters, you can Normal Summon this card without Tributing.",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your opponent's Main Phase, if you control a \"Windwitch\" monster other than \"Windwitch - Blizzard Bell\" (Quick Effect): You can send this card from your hand or field to the GY; inflict 500 damage to your opponent.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? !((g.isMyTurn != null && g.isMyTurn !== false)) : $0)) ? (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["windwitch", "windwitch - blizzard bell"],
          kind: "monster",
        },
      }, g)) > 0) : $1);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Windwitch - Blizzard Bell" });
