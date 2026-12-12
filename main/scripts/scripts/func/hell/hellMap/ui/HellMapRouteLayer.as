package func.hell.hellMap.ui
{
   import cfg.Global;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import func.hell.hellMap.data.HellMapConfigData;
   import func.hell.hellMap.data.HellMapConfigDataItem;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class HellMapRouteLayer extends CommonSubUI
   {
      
      private var m_sprite:Sprite;
      
      private var m_existArr:Array = [];
      
      public function HellMapRouteLayer(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_sprite = m_content as Sprite;
      }
      
      public function drawLine(param1:int) : void
      {
      }
      
      public function updateByPointId(param1:int) : void
      {
         var _loc4_:BitmapData = null;
         var _loc6_:HellMapConfigDataItem = HellMapConfigData.getInstance().getItem(param1);
         if(_loc6_.route <= 1)
         {
            return;
         }
         var _loc3_:int = _loc6_.camp;
         var _loc5_:Array = HellMapConfigData.getInstance().getCampArr(_loc3_);
         var _loc2_:HellMapConfigDataItem = _loc5_[_loc6_.route - 1];
         if(_loc2_ && m_existArr.indexOf(_loc6_.pointId) == -1)
         {
            m_existArr.push(_loc6_.pointId);
            _loc4_ = Global.g_ResourcesManager.getResForBitmap("HellMap_RouteBmp");
            m_sprite.graphics.lineStyle(5,0,1);
            m_sprite.graphics.lineBitmapStyle(_loc4_);
            m_sprite.graphics.moveTo(_loc6_.pointX + 34,_loc6_.pointY + 34);
            m_sprite.graphics.lineTo(_loc2_.pointX + 34,_loc2_.pointY + 34);
         }
      }
   }
}

