// GENERATED from 65676461.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_pick } from '../kit.js';

export default defineCard(65676461, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when this attacking card destroys an opponent's monster by battle and sends it to the GY: You can detach 1 material from this card; Special Summon the destroyed monster to your opponent's field in Attack Position (but it loses 1000 ATK), and if you do, this card can make a second attack during this ",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let $0;
      let pick = await kit_pick(g, {
        t: "search",
        who: "me",
        where: "deck",
        filter: {
          kind: "monster",
        },
        n: {
          min: 1,
          max: 1,
        },
      }, "Choose a monster to Special Summon");
      $0 = pick;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const i = $i3 + 1; const h = $0[$i3];
        if ((g.freeMonsterZones(g.opponent) > 0)) {
          g.specialSummon(h, {
            player: g.opponent,
            position: "attack",
          });
        }
      }
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: -1000,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "attack_twice",
        dur: "end_turn",
      });
    },
  });
}, { name: "Number 32: Shark Drake" });
