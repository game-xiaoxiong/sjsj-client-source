package ui.profile
{
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.RoleData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import ui.shortcut.ShortcutControl;
   
   public class AMPcontroller
   {
      
      private static var m_instance:AMPcontroller;
      
      public function AMPcontroller()
      {
         super();
      }
      
      public static function get instance() : AMPcontroller
      {
         if(m_instance == null)
         {
            m_instance = new AMPcontroller();
         }
         return m_instance;
      }
      
      private function isShowAMP(param1:PlayerData) : Boolean
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc3_:Array = null;
         if(param1)
         {
            if(param1.currentSlotData)
            {
               _loc2_ = GameData.g_soulKeyBox.getValue(param1.currentSlotData.itemId);
               if(_loc2_.awakeMode == 1)
               {
                  if(param1.currentSlotData.ball)
                  {
                     _loc3_ = param1.currentSlotData.ball.soulBallSkillArr;
                     if(param1.awakeLevel == 5)
                     {
                        return true;
                     }
                  }
               }
            }
         }
         return false;
      }
      
      public function updateAMP(param1:IroleData, param2:MovieClip) : void
      {
         var _loc3_:Boolean = false;
         if(param2)
         {
            param2.visible = false;
            param2.stop();
         }
         var _loc4_:RoleData = param1 as RoleData;
         if(_loc4_.id == GameData.me.id)
         {
            _loc3_ = ShortcutControl.getInstance().getShortcutView().isShowAMP();
         }
         else
         {
            _loc3_ = isShowAMP(param1 as PlayerData);
         }
         if(_loc4_ && _loc3_ && _loc4_.iCurAMP >= _loc4_.iMaxAMP)
         {
            param2.visible = true;
            param2.play();
         }
      }
   }
}

