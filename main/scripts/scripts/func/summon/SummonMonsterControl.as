package func.summon
{
   import cfg.staticCFG;
   import control.data.DataBackpackControl;
   import control.effect.HitEffectControl;
   import control.map.MapGridControl;
   import data.GameData;
   import data.MonsterData;
   import data.propData.PropFitData;
   import data.propData.SummonData;
   import flash.geom.Point;
   import net.protocol.goods.Send;
   import ui.prompt.PromptControl;
   
   public class SummonMonsterControl
   {
      
      public function SummonMonsterControl()
      {
         super();
      }
      
      public static function summonByItemId(param1:int, param2:int) : void
      {
         var _loc3_:Vector.<Point> = undefined;
         var _loc8_:Vector.<Point> = undefined;
         var _loc7_:int = 0;
         var _loc4_:Point = null;
         if(staticCFG.currentFightArea == 0)
         {
            PromptControl.getInstance().autoDestroyText("怪物兵卡只能在战斗中使用");
            return;
         }
         var _loc5_:PropFitData = GameData.g_propList.getProp(param1) as PropFitData;
         var _loc6_:Point = new Point(GameData.me.x,GameData.me.y);
         if(_loc5_)
         {
            _loc3_ = SummonData.getSummonParam(param1);
            if(_loc3_)
            {
               _loc8_ = new Vector.<Point>();
               _loc7_ = 0;
               while(_loc7_ < _loc3_.length)
               {
                  _loc4_ = MapGridControl.getInstance().checkMoveEndValue(_loc6_,GameData.me.panelDir,_loc3_[_loc7_]);
                  _loc8_.push(_loc4_);
                  _loc7_++;
               }
            }
         }
         Send.useRenew(param2,_loc8_);
         DataBackpackControl.getInstance().addNewCD(param1,false);
      }
      
      public static function receiveSummonMonster(param1:MonsterData) : void
      {
         if(SummonData.isSummonMonster(param1.classID))
         {
            HitEffectControl.addHitEffect(5202,param1);
         }
      }
   }
}

