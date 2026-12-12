package newFunc.ghostPractice
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.movieClip.F_soulFrame;
   import wx.core.UIComponent;
   
   public class GhostPracticeSoulGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_mcSoulBg:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_avatar:F_soulFrame;
      
      private var m_soulId:int;
      
      private var m_index:int;
      
      public function GhostPracticeSoulGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         this.m_btnAdd = m_content["fla_btnAdd"] as SimpleButton;
         this.m_btnAdd.addEventListener("click",onAddClick);
         m_mcSoulBg = m_content["fla_mcSoulBg"];
         m_mcSoulBg.gotoAndStop(2);
         m_mcAvatarHolder = m_content["fla_mcAvatarHolder"] as MovieClip;
         m_mcAvatarHolder.addEventListener("click",onAddClick);
      }
      
      private function onAddClick(param1:MouseEvent) : void
      {
         trace("onAddClick onAddClick onAddClick");
         if(m_index == 2 && GhostPracticeControl.getInstance().getPracticeLvl() < 3)
         {
            PromptControl.getInstance().autoDestroyText("当前修行等级未满3层");
            return;
         }
         GhostPracticeControl.getInstance().openSoulInputPanel(m_soulId,m_index);
      }
      
      public function refresh(param1:int, param2:int) : void
      {
         m_soulId = param1;
         m_index = param2;
         m_mcSoulBg.gotoAndStop(2);
         switch(m_index - 1)
         {
            case 0:
               if(GhostPracticeControl.getInstance().ghostSpecId != "")
               {
                  setSoul(GhostPracticeControl.getInstance().ghostSpecId);
               }
               this.m_btnAdd.visible = GhostPracticeControl.getInstance().ghostSpecId == "";
               break;
            case 1:
               if(GhostPracticeControl.getInstance().soulSpecId != "")
               {
                  setSoul(GhostPracticeControl.getInstance().soulSpecId);
               }
               this.m_btnAdd.visible = GhostPracticeControl.getInstance().getPracticeLvl() == 3 && GhostPracticeControl.getInstance().soulSpecId == "";
         }
      }
      
      private function setSoul(param1:String) : void
      {
         var _loc3_:PropBaseData = null;
         m_mcSoulBg.gotoAndStop(1);
         _loc3_ = GameData.g_goodsList.getItem(param1);
         var _loc2_:ResetBitmap = new ResetBitmap();
         var _loc4_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc3_.itemId);
         _loc2_.getBitmapDataByStr(_loc4_.avatarName,15);
         _loc2_.x = 0;
         _loc2_.y = 0;
         if(!_loc2_.parent)
         {
            m_mcAvatarHolder.addChildAt(_loc2_,0);
         }
      }
   }
}

