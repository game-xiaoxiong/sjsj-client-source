package func.barracks.godCamp.ui
{
   import cfg.Global;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonInputText;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class GodCampAnnouncePanel extends GodCampBasePanel
   {
      
      private var m_txtInputExternal:CommonInputText;
      
      private var m_txtInputInternal:CommonInputText;
      
      private var m_btnConfirm:GodCampFuncBtn;
      
      public function GodCampAnnouncePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtInputExternal = new CommonInputText(m_mainView["fla_txtInputExternal"],this,0,"面向广大小武将的招募公告...");
         m_txtInputExternal.focusInColor = 0;
         m_txtInputExternal.focusOutColor = 6710886;
         m_txtInputExternal.maxChar = 30;
         m_txtInputInternal = new CommonInputText(m_mainView["fla_txtInputInternal"],this,0,"此公告只有营内成员可以看到...");
         m_txtInputInternal.focusInColor = 0;
         m_txtInputInternal.focusOutColor = 6710886;
         m_txtInputInternal.maxChar = 30;
         m_btnConfirm = new GodCampFuncBtn(m_mainView["fla_btnConfirm"],10,this);
         m_btnConfirm.updateParamArr(m_txtInputInternal,m_txtInputExternal);
         m_txtInputExternal.bold = true;
         m_txtInputInternal.bold = true;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         moveable = true;
         resourceName = "GodCamp";
         mainViewClass = "GodCamp_Announcement_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      private function checkName(param1:String, param2:CommonInputText) : void
      {
         if(StringUtil.getMaskWord().IsKeyWord(param1) == 1)
         {
            param2.setText(CommonUtils.getBadDefaultName());
         }
         else
         {
            param2.setText(param1);
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         checkName(m_funcData.internalNotice,m_txtInputInternal);
         checkName(m_funcData.externalNotice,m_txtInputExternal);
         Global.g_Stage.focus = m_txtInputInternal.txt;
      }
   }
}

