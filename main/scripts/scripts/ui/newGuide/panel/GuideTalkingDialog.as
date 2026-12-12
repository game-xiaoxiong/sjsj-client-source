package ui.newGuide.panel
{
   import Loading.LoadingConf;
   import cfg.staticCFG;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.taskData.TaskDataUtil;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.newGuide.GuideRewardGroup;
   import ui.newGuide.NewGuideControl;
   import ui.newGuide.OneGuideData;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_dialogTextField;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class GuideTalkingDialog extends UIComponent
   {
      
      protected var m_content:MovieClip;
      
      protected var m_backGround:Sprite;
      
      protected var m_mcOutSoulMark:MovieClip;
      
      protected var m_textChapterFirstName:F_label;
      
      protected var m_textChapterSecondName:F_label;
      
      protected var m_textAnswer:F_label;
      
      protected var m_mcRewardFrame:MovieClip;
      
      protected var m_rewardGridVec:Vector.<F_absGrid>;
      
      protected var m_btnCancel:F_button;
      
      protected var m_btnConfirm:F_button;
      
      protected var m_mcAnswerPanel:MovieClip;
      
      protected var m_textHint:F_label;
      
      protected var m_textDialog:F_dialogTextField;
      
      protected var m_btnJumpOver:F_button;
      
      protected var m_textTalkerName:F_label;
      
      protected var m_mcTalkerPicHolder:MovieClip;
      
      protected var m_mcUpBackGround:MovieClip;
      
      protected var m_mcDownBackGround:MovieClip;
      
      protected var m_data:OneGuideData;
      
      protected var m_headPic:ResetBitmap;
      
      protected var m_textOver:Boolean;
      
      protected var m_mcNextSign:MovieClip;
      
      private var m_specialArr:Array;
      
      public function GuideTalkingDialog(param1:MovieClip)
      {
         super();
         this.layer = 9;
         this.m_content = param1;
         initName();
         this.m_backGround = new Sprite();
         this.m_backGround.graphics.beginFill(3355443,0.5);
         this.m_backGround.graphics.drawRect(0,0,1000,560);
         this.addChild(this.m_backGround);
         this.addChild(this.m_content);
         this.closeByEsc = false;
      }
      
      public function resetData(param1:OneGuideData) : void
      {
         this.clear();
         if(!param1)
         {
            this.m_data = null;
            return;
         }
         if(param1.type != 1)
         {
            throw new Error("设置指引聊天框时类型不对啊！");
         }
         this.m_data = param1;
         this.checkSpecial();
         initEventListener();
         initPanel();
         playText();
      }
      
      private function checkSpecial() : void
      {
         var _loc3_:String = null;
         var _loc2_:Array = null;
         m_specialArr = [];
         var _loc1_:Array = this.m_data.special.split(";");
         for each(_loc3_ in _loc1_)
         {
            _loc2_ = _loc3_.split(":");
            m_specialArr[_loc2_[0]] = _loc2_[1];
         }
      }
      
      public function clear() : void
      {
         this.removeAllListener();
      }
      
      override public function show() : void
      {
         super.show();
         staticCFG.guideStopKey = true;
      }
      
      override public function hide() : void
      {
         super.hide();
         staticCFG.guideStopKey = false;
      }
      
      private function initPanel() : void
      {
         var _loc1_:SoulAvatarData = null;
         this.m_textChapterFirstName.text = this.m_data.sectionFirstName;
         this.m_textChapterSecondName.text = this.m_data.sectionSecondName;
         this.m_textChapterFirstName.visible = true;
         this.m_textChapterSecondName.visible = true;
         this.m_mcUpBackGround.visible = true;
         if(this.m_data.speakerName == "PLAYERNAME")
         {
            this.m_textTalkerName.text = GameData.me.name;
         }
         else
         {
            this.m_textTalkerName.text = this.m_data.speakerName;
         }
         if(this.m_data.headPic == "PLAYER")
         {
            if(GameData.me.sex == 1)
            {
               this.m_headPic.getBitmapDataByStr("scene_touxiang_bsx_nan");
               this.m_headPic.x = this.m_data.headX;
               this.m_headPic.y = this.m_data.headY;
            }
            else
            {
               this.m_headPic.getBitmapDataByStr("scene_touxiang_bsx_nv");
               this.m_headPic.x = this.m_data.headX - 100;
               this.m_headPic.y = this.m_data.headY;
            }
         }
         else if(this.m_data.headPic == "PLAYERSOUL")
         {
            _loc1_ = DataSoulAvatarControl.getInstance().getSoulAvata(GameData.me.soulID);
            if(_loc1_)
            {
               this.m_headPic.getBitmapDataByStr(_loc1_.bodyName);
               this.m_headPic.x = _loc1_.bodyX;
               this.m_headPic.y = _loc1_.bodyY;
            }
            else if(GameData.me.sex == 1)
            {
               this.m_headPic.getBitmapDataByStr("scene_touxiang_bsx_nan");
               this.m_headPic.x = this.m_data.headX;
               this.m_headPic.y = this.m_data.headY;
            }
            else
            {
               this.m_headPic.getBitmapDataByStr("scene_touxiang_bsx_nv");
               this.m_headPic.x = this.m_data.headX - 100;
               this.m_headPic.y = this.m_data.headY;
            }
         }
         else
         {
            this.m_headPic.getBitmapDataByStr(this.m_data.headPic);
            this.m_headPic.x = this.m_data.headX;
            this.m_headPic.y = this.m_data.headY;
         }
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_textChapterFirstName = new F_label(m_content["fla_mcUpBackGround"]["fla_textChapterFirstName"] as TextField);
         m_textChapterSecondName = new F_label(m_content["fla_mcUpBackGround"]["fla_textChapterSecondName"] as TextField);
         m_mcOutSoulMark = m_content["fla_mcOutSoulMark"];
         m_textAnswer = new F_label(m_content["fla_textAnswer"] as TextField);
         m_mcRewardFrame = m_content["fla_mcRewardFrame"] as MovieClip;
         m_mcNextSign = m_content["fla_mcNextSign"] as MovieClip;
         m_mcNextSign.gotoAndStop(1);
         m_mcNextSign.visible = false;
         m_rewardGridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_rewardGridVec.push(new F_absGrid(_loc1_,m_content["fla_mcRewardFrame"]["fla_mcRewardGrid" + (_loc1_ + 1)] as MovieClip));
            _loc1_++;
         }
         m_btnCancel = new F_button(m_content["fla_btnCancel"] as SimpleButton);
         m_btnConfirm = new F_button(m_content["fla_btnConfirm"] as SimpleButton);
         m_mcAnswerPanel = m_content["fla_mcAnswerPanel"] as MovieClip;
         m_textHint = new F_label(m_content["fla_mcAnswerPanel"]["fla_textHint"] as TextField);
         m_textDialog = new F_dialogTextField(m_content["fla_mcAnswerPanel"]["fla_textDialog"] as TextField);
         m_btnJumpOver = new F_button(m_content["fla_mcUpBackGround"]["fla_btnJumpOver"] as SimpleButton);
         m_textTalkerName = new F_label(m_content["fla_textTalkerName"] as TextField);
         m_mcTalkerPicHolder = m_content["fla_mcTalkerPicHolder"] as MovieClip;
         m_mcUpBackGround = m_content["fla_mcUpBackGround"] as MovieClip;
         m_mcDownBackGround = m_content["fla_mcDownBackGround"] as MovieClip;
         m_headPic = new ResetBitmap();
         this.m_mcTalkerPicHolder.addChild(this.m_headPic);
         m_mcOutSoulMark.visible = false;
      }
      
      private function initEventListener() : void
      {
         this.m_btnCancel.addEventListener("click",onClickCancel);
         this.m_btnConfirm.addEventListener("click",onClickConfirm);
         this.m_btnJumpOver.addEventListener("click",onClickJumpOver);
         this.addEventListener("click",onClickToNext);
      }
      
      private function showText() : void
      {
         switch(m_data.showType)
         {
            case 0:
               this.m_btnCancel.visible = false;
               this.m_btnConfirm.visible = false;
               this.m_btnJumpOver.visible = false;
               if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
               {
                  if(this.m_data.index > 7 && this.m_data.index < 32)
                  {
                     this.m_btnJumpOver.visible = true;
                  }
               }
               this.m_textAnswer.visible = true;
               break;
            case 1:
               this.m_btnCancel.visible = false;
               this.m_btnConfirm.visible = false;
               this.m_btnJumpOver.visible = true;
               this.m_textAnswer.visible = false;
               break;
            case 2:
               this.m_btnCancel.visible = true;
               this.m_btnConfirm.visible = true;
               this.m_btnJumpOver.visible = false;
               this.m_textAnswer.visible = false;
         }
         this.m_textAnswer.htmlText = "<u>" + this.m_data.answer + "</u>";
         this.m_textHint.text = this.m_data.hint;
         if(m_btnJumpOver.visible)
         {
            m_btnJumpOver.visible = this.m_data.index > 34;
         }
      }
      
      private function playText() : void
      {
         this.m_btnCancel.visible = false;
         this.m_btnConfirm.visible = false;
         this.m_btnJumpOver.visible = false;
         this.m_textAnswer.visible = false;
         this.m_textHint.visible = false;
         this.m_mcRewardFrame.visible = false;
         this.m_textDialog.addText(this.changeText(this.m_data.text));
         this.m_textDialog.addEventListener("complete",onTextComplete);
         m_textOver = false;
      }
      
      protected function onTextComplete(param1:Event) : void
      {
         this.m_textDialog.removeEventListener("complete",onTextComplete);
         this.initReward();
         this.showText();
         this.m_textOver = true;
      }
      
      protected function changeText(param1:String) : String
      {
         var _loc4_:String = TaskDataUtil.convertTextColor(param1);
         var _loc6_:String = "$PLAYERNAME$";
         while(_loc4_.indexOf(_loc6_) != -1)
         {
            _loc4_ = _loc4_.replace(_loc6_,GameData.me.name);
         }
         var _loc5_:String = "$SOULNAME$";
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         var _loc3_:String = "？";
         if(_loc2_)
         {
            _loc2_ = SoulModel.getInstance().getSoul(1);
         }
         if(_loc2_)
         {
            _loc3_ = _loc2_.ball.name;
         }
         while(_loc4_.indexOf(_loc5_) != -1)
         {
            _loc4_ = _loc4_.replace(_loc5_,_loc3_);
         }
         return _loc4_;
      }
      
      private function initReward() : void
      {
         var _loc2_:GuideRewardGroup = null;
         var _loc1_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc3_:int = 0;
         if(this.m_data.rewardShow != null)
         {
            this.m_mcRewardFrame.visible = true;
            _loc1_ = 0;
            _loc3_ = 0;
            while(_loc3_ < 5)
            {
               this.m_rewardGridVec[_loc3_].visible = false;
               _loc3_++;
            }
            for each(_loc2_ in this.m_data.rewardShow)
            {
               this.m_rewardGridVec[_loc1_].visible = true;
               _loc4_ = GameData.g_propList.getProp(_loc2_.id);
               _loc4_.curHeapNum = _loc2_.count;
               this.m_rewardGridVec[_loc1_].addOrUpdateIcon(_loc4_);
               _loc1_++;
            }
         }
         else
         {
            this.m_mcRewardFrame.visible = false;
         }
      }
      
      private function removeAllListener() : void
      {
         this.m_btnCancel.removeEventListener("click",onClickCancel);
         this.m_btnConfirm.removeEventListener("click",onClickConfirm);
         this.m_btnJumpOver.removeEventListener("click",onClickJumpOver);
         this.removeEventListener("click",onClickToNext);
         this.m_textDialog.removeEventListener("complete",onTextComplete);
      }
      
      private function onClickJumpOver(param1:MouseEvent) : void
      {
         NewGuideControl.getInstance().jumpTo(32);
         param1.stopPropagation();
      }
      
      private function onClickConfirm(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         this.toComplete();
      }
      
      private function onClickCancel(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function onClickToNext(param1:MouseEvent) : void
      {
         if(this.m_textOver)
         {
            this.toComplete();
         }
         else
         {
            this.m_textDialog.skip(1000);
         }
      }
      
      private function toComplete() : void
      {
         if(this.m_specialArr["closePalace"])
         {
            ModuleManager.getInstance().closePanel(StaticModule.name_SoulCatch);
            ModuleManager.getInstance().closePanel(StaticModule.name_SoulPalace);
         }
         this.dispatchEvent(new Event("complete"));
      }
   }
}

