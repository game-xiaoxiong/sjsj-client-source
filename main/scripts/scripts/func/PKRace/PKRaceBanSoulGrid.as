package func.PKRace
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   import uiComponent.tip.F_itemTip;
   import wx.core.UIComponent;
   
   public class PKRaceBanSoulGrid extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_mcHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_tips:String;
      
      private var m_tip:F_itemTip;
      
      public function PKRaceBanSoulGrid(param1:MovieClip)
      {
         super();
         m_view = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_soulAvatar = new ResetBitmap();
         m_mcHolder = m_view["fla_mcAvatarHolder"] as MovieClip;
         m_mcHolder.addChild(m_soulAvatar);
         m_tip = new F_itemTip(m_mcHolder);
         m_tip.tipWidth = 300;
      }
      
      public function setData(param1:int, param2:String) : void
      {
         m_view.visible = true;
         var _loc3_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(param1);
         if(_loc3_)
         {
            m_tips = _loc3_.name + "\n" + param2;
            m_soulAvatar.getBitmapDataByStr(_loc3_.avatarName,15);
         }
         m_tip.tipContent = m_tips;
      }
      
      public function clear() : void
      {
         m_tips = "";
         m_view.visible = false;
      }
   }
}

