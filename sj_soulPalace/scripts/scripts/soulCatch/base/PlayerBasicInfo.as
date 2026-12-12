package soulCatch.base
{
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   
   public class PlayerBasicInfo extends F_displayPlugin
   {
      
      private static const ROLE_INFO:int = 1;
      
      private static const VipIconName:Array = ["SJ_VIP_LV_ONE","SJ_VIP_LV_TWO","SJ_VIP_LV_THREE","SJ_VIP_LV_FOUR","SJ_VIP_LV_FIVE"];
      
      private var m_player:PlayerData;
      
      private var m_innerFrame:DisplayObject;
      
      private var m_gridList:Array;
      
      private var m_vipIcon:Bitmap;
      
      private var m_frame:MovieClip;
      
      private var m_suitArr:Array;
      
      private var m_abilityArray:Array;
      
      private var m_infoBitmap:Bitmap;
      
      private var m_line:Bitmap;
      
      public function PlayerBasicInfo(param1:MovieClip)
      {
         var _loc2_:IroleData = null;
         super(param1);
         this.m_frame = param1;
         _loc2_ = GameData.me;
         this.initUI();
      }
      
      private function initUI() : void
      {
      }
   }
}

