package debuge
{
   import cfg.Global;
   import control.load.ProxyMsgControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   import uiComponent.text.F_textInput;
   import utils.DateManage;
   
   public class DynamicCheckPanel extends CommonWindow
   {
      
      private var m_btnReset:SimpleButton;
      
      private var m_txtPos:F_textInput;
      
      private var m_normalVec:Vector.<F_absGrid>;
      
      private var m_rareVec:Vector.<F_absGrid>;
      
      private var m_txtName:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_mcAvatar:MovieClip;
      
      private var m_avatar:F_soulFrame;
      
      private var m_bitmap:ResetBitmap;
      
      private var m_Width:Number;
      
      private var m_mcSkinDesc:MovieClip;
      
      private var m_avatarRes:String = "";
      
      private var m_txtPos1:F_textInput;
      
      private var m_btnReset1:SimpleButton;
      
      private var m_btnTime:SimpleButton;
      
      private var m_txtTime:F_textInput;
      
      private var m_btnFrame:SimpleButton;
      
      public function DynamicCheckPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         this.x = 130;
         this.y = 70;
         m_mcAvatar = m_mainView["fla_mcAvatarHolder"] as MovieClip;
         m_bitmap = new ResetBitmap();
         m_mcAvatar.addChild(m_bitmap);
         m_avatar = new F_soulFrame(m_mcAvatar,true);
         m_txtDesc = new F_label(m_mainView["fla_mcSkinDesc"]["fla_txtDesc"]);
         m_txtPos = new F_textInput(m_mainView["fla_mcSkinDesc"]["fla_txtPos"]);
         m_btnReset = m_mainView["fla_mcSkinDesc"]["fla_btnReset"] as SimpleButton;
         m_txtPos.visible = false;
         m_btnReset.visible = false;
         m_txtPos1 = new F_textInput(m_mainView["fla_mcStoryDesc"]["fla_txtPos"]);
         m_btnReset1 = m_mainView["fla_mcStoryDesc"]["fla_btnReset"] as SimpleButton;
         m_btnReset.addEventListener("click",this.resetBtnOnClick);
         m_btnReset1.addEventListener("click",this.resetBtnOnClick1);
         m_txtPos.visible = true;
         m_btnReset.visible = true;
         m_btnTime = m_mainView["fla_btnDebugTime"];
         m_txtTime = new F_textInput(m_mainView["fla_inputDebugTime"]);
         m_btnTime.addEventListener("click",onTime);
         m_btnFrame = m_mainView["fla_btnDebugFrame"];
         m_btnFrame.addEventListener("click",onFrame);
      }
      
      private function onTime(param1:MouseEvent) : void
      {
         DateManage.getInstance().setClientDebugTime(DateManage.getInstance().getDateByStr(m_txtTime.text));
      }
      
      private function onFrame(param1:MouseEvent) : void
      {
         if(Global.g_Stage.frameRate < 40)
         {
            Global.g_Stage.frameRate = 59;
         }
         else
         {
            Global.g_Stage.frameRate = 29;
         }
      }
      
      private function resetBtnOnClick1(param1:MouseEvent) : void
      {
         NewStoryModule.getInstance().startStory(int(m_txtPos1.text));
      }
      
      private function avatarComplete(param1:Event) : void
      {
         m_bitmap.setScale(m_Width,m_Width);
      }
      
      private function resetBtnOnClick(param1:MouseEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:String = null;
         var _loc4_:PropBaseData = null;
         if(m_txtPos.text != "")
         {
            _loc3_ = m_txtPos.text.split(",");
            _loc2_ = ProxyMsgControl.getInstance().getDynamicByIndex(_loc3_[0]);
            m_txtDesc.text = "资源路径：" + _loc2_;
            if(_loc2_ != "")
            {
               if(_loc3_[1] != null)
               {
                  m_Width = _loc3_[1];
                  m_bitmap.addEventListener("IconComplete",avatarComplete);
               }
               else
               {
                  m_bitmap.removeEventListener("IconComplete",avatarComplete);
               }
               m_bitmap.getBitmapDataByStr(_loc2_);
               if(_loc2_.indexOf("icon_") > -1)
               {
                  _loc4_ = GameData.g_propList.getProp(int(_loc2_.split("_")[1]));
                  if(_loc4_)
                  {
                     m_txtDesc.text = "资源路径：" + _loc2_ + "   道具名称：" + _loc4_.name;
                  }
               }
            }
            else
            {
               m_bitmap.getBitmapDataByStr(_loc2_);
               PromptControl.getInstance().debugText("没有对应的资源文件，检查输入图码是否正确");
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DynamicCheck_RES";
         mainViewClass = "SJ_DynamicCheck";
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         m_bitmap.getBitmapDataByStr("");
         m_txtDesc.text = "";
         m_txtPos.text = "";
         super.windowClose();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      public function refresh() : void
      {
      }
   }
}

