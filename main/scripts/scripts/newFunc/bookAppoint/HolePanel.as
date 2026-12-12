package newFunc.bookAppoint
{
   import animation.ITween;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import ui.soul.godSelected.WeaponGhostHole;
   import ui.topButton.TopButtonControl;
   
   public class HolePanel implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_mcHoleVec:Vector.<WeaponGhostHole>;
      
      private var m_qiHunArr:Array;
      
      public function HolePanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc6_:WeaponGhostHole = null;
         var _loc9_:PropBaseData = null;
         var _loc2_:String = null;
         var _loc7_:Array = null;
         var _loc4_:WeaponGhostData = null;
         m_mcHoleVec = new Vector.<WeaponGhostHole>();
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("FIVE_YEAR_ORDER");
         var _loc10_:String = _loc1_["Param4"];
         m_qiHunArr = _loc10_.split(",");
         _loc8_ = 0;
         while(_loc8_ < 5)
         {
            _loc3_ = int(m_qiHunArr[_loc8_]);
            _loc5_ = m_content["fla_mcHole" + (_loc8_ + 1)] as MovieClip;
            _loc5_.scaleX = 0.9;
            _loc5_.scaleY = 0.9;
            _loc6_ = new WeaponGhostHole(_loc5_,_loc8_ + 1);
            _loc9_ = GameData.g_propList.getProp(_loc3_);
            _loc2_ = (_loc9_ as PropFitData).descString;
            _loc7_ = _loc2_.split(",");
            _loc4_ = GameData.g_weaponGhostList.getProp(int(_loc7_[1]));
            _loc4_.soulId = 0;
            _loc4_.level = 1;
            _loc4_.actId++;
            _loc6_.ghostLevel = "";
            _loc6_.ghostName = "";
            _loc6_.isShowLevelUp(false);
            _loc6_.isLock = false;
            _loc6_.grid.addOrUpdateIcon(_loc4_,6,true);
            m_mcHoleVec.push(_loc6_);
            _loc8_++;
         }
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:WeaponGhostHole in m_mcHoleVec)
         {
            _loc2_.grid.render(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

