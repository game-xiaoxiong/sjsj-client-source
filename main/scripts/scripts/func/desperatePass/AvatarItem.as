package func.desperatePass
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.F_displayPlugin;
   import utils.ColorTool;
   
   public class AvatarItem extends F_displayPlugin
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_soulId:int = 0;
      
      private var _ifHave:Boolean;
      
      public function AvatarItem(param1:MovieClip)
      {
         super(param1);
         m_content = param1;
         initUI();
         RegisterEvent();
      }
      
      private function initUI() : void
      {
         m_soulAvatar = new ResetBitmap();
         m_mcAvatarHolder = m_content["fla_mcAvatarHolder"] as MovieClip;
         m_mcAvatarHolder.addChild(this.m_soulAvatar);
         m_soulAvatar.x = 28;
         m_soulAvatar.y = 28;
      }
      
      private function RegisterEvent() : void
      {
         m_mcAvatarHolder.addEventListener("click",OnBtnClicked);
      }
      
      private function OnBtnClicked(param1:MouseEvent) : void
      {
         if(_ifHave)
         {
            DesperatePassControl.getInstance().setSelectSoulId(m_soulId);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("未拥有该武魂");
         }
      }
      
      public function setSoulData(param1:int, param2:int) : void
      {
         var _loc3_:SoulAvatarData = null;
         m_soulId = param1;
         if(m_soulId == 0 || m_soulId < 0)
         {
            m_soulAvatar.bitmapData = null;
            m_soulAvatar.getBitmapDataByStr("");
         }
         else
         {
            _loc3_ = DataSoulAvatarControl.getInstance().getSoulAvata(m_soulId);
            m_soulAvatar.getBitmapDataByStr(_loc3_.smallCircleBattleAvatar,15);
         }
         m_mcAvatarHolder.filters = ColorTool.FILTER_GREY_COLOR;
         _ifHave = param2 > 0;
         if(param2)
         {
            m_mcAvatarHolder.filters = null;
         }
      }
   }
}

