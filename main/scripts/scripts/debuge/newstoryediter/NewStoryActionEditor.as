package debuge.newstoryediter
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.story.StoryAnimationItem;
   import ui.story.StoryDataControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_textInput;
   
   public class NewStoryActionEditor
   {
      
      private var m_mcView:MovieClip;
      
      private var m_viewActions:NewStoryStepsView;
      
      private var m_arrIds:Array;
      
      private var m_btnReset:F_button;
      
      private var m_vecVars:Vector.<NewStoryVar>;
      
      private var m_btnClose:F_button;
      
      private var m_btnSave:F_button;
      
      private var m_btnCheck:F_button;
      
      private var m_txtCheckId:F_textInput;
      
      private var m_btnSee:F_button;
      
      private var m_btnStop:F_button;
      
      private var m_testAnimation:StoryAnimationItem;
      
      private var m_btnNew:F_button;
      
      private var m_btnToXML:F_button;
      
      public function NewStoryActionEditor(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initEditor();
      }
      
      private function initEditor() : void
      {
         var _loc5_:XMLList = null;
         var _loc1_:NewStoryVar = null;
         var _loc3_:int = 0;
         var _loc2_:String = null;
         m_viewActions = new NewStoryStepsView(m_mcView["fla_mcSteps"]);
         m_btnReset = new F_button(m_mcView["fla_btnReset"]);
         m_btnReset.addEventListener("click",onReset);
         m_btnReset.visible = false;
         var _loc4_:XML = StoryDataControl.getInstance().getAnimation(1);
         if(_loc4_ == null)
         {
            PromptControl.getInstance().debugText("动作ID：1不存在哦");
         }
         else
         {
            m_vecVars = new Vector.<NewStoryVar>();
            _loc5_ = _loc4_.attributes();
            _loc3_ = 0;
            for each(var _loc6_:XML in _loc5_)
            {
               _loc2_ = String(_loc6_.name());
               PromptControl.getInstance().debugText(_loc2_);
               _loc1_ = new NewStoryVar();
               m_vecVars.push(_loc1_);
               _loc1_.initVar(_loc2_,_loc2_);
               _loc1_.y = int(_loc3_ / 2) * 40 + 100;
               if(_loc3_ % 2 == 0)
               {
                  _loc1_.x = 0;
               }
               else
               {
                  _loc1_.x = 200;
               }
               m_mcView.addChild(_loc1_);
               _loc3_++;
            }
            m_mcView["fla_mcBG"].height = int(_loc3_ / 2) * 40 + 140;
         }
         m_btnClose = new F_button(m_mcView["fla_btnClose"]);
         m_btnClose.addEventListener("click",onClose);
         m_btnSave = new F_button(m_mcView["fla_btnSave"]);
         m_btnSave.addEventListener("click",onSave);
         m_btnCheck = new F_button(m_mcView["fla_btnCheck"]);
         m_btnCheck.addEventListener("click",onCheck);
         m_txtCheckId = new F_textInput(m_mcView["fla_txtCheckActionId"]);
         m_txtCheckId.maxChars = 6;
         m_txtCheckId.restrict = "0-9";
         m_btnSee = new F_button(m_mcView["fla_btnSee"]);
         m_btnSee.addEventListener("click",onPlayAnimation);
         m_btnStop = new F_button(m_mcView["fla_btnStop"]);
         m_btnStop.addEventListener("click",onStopAnimation);
         m_btnNew = new F_button(m_mcView["fla_btnNew"]);
         m_btnNew.addEventListener("click",onNew);
         m_btnToXML = new F_button(m_mcView["fla_btnToXML"]);
         m_btnToXML.addEventListener("click",onToXML);
      }
      
      public function updateActionEditor(param1:String) : void
      {
         if(param1 == null)
         {
            m_mcView.visible = false;
            return;
         }
         m_mcView.visible = true;
         m_arrIds = param1.split(/,/);
         m_viewActions.setactionids(m_arrIds);
         m_viewActions.updateStep(m_arrIds.length);
      }
      
      public function updateActionContent(param1:int) : void
      {
         var _loc4_:String = null;
         var _loc3_:XML = StoryDataControl.getInstance().getAnimation(param1);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().debugText("动作ID：" + param1 + "不存在哦");
         }
         else
         {
            for each(var _loc2_:NewStoryVar in m_vecVars)
            {
               _loc4_ = _loc2_.strKey;
               _loc2_.updateVar(_loc3_.@[_loc4_]);
            }
         }
      }
      
      private function onReset(param1:MouseEvent) : void
      {
         StoryDataControl.getInstance().resetXML();
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         updateActionEditor(null);
      }
      
      private function onSave(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         for each(var _loc5_:NewStoryVar in m_vecVars)
         {
            if(_loc5_.strKey == "id")
            {
               _loc4_ = int(_loc5_.getValue());
            }
         }
         var _loc3_:XML = StoryDataControl.getInstance().getAnimation(_loc4_);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().debugText("动作ID：" + _loc4_ + "不存在哦，查看下ID是否正确?");
         }
         else
         {
            for each(var _loc2_:NewStoryVar in m_vecVars)
            {
               _loc3_.@[_loc2_.strKey] = [_loc2_.getValue()];
            }
            PromptControl.getInstance().debugText("动作ID：" + _loc4_ + "保存成功");
         }
      }
      
      private function onCheck(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_txtCheckId.text);
         updateActionContent(_loc2_);
      }
      
      private function onPlayAnimation(param1:MouseEvent) : void
      {
         onStopAnimation(null);
         m_testAnimation = new StoryAnimationItem(toXml());
      }
      
      private function onStopAnimation(param1:MouseEvent) : void
      {
         if(m_testAnimation)
         {
            m_testAnimation.destroy();
         }
      }
      
      private function onNew(param1:MouseEvent) : void
      {
         var _loc4_:XML = null;
         var _loc2_:int = int(m_txtCheckId.text);
         var _loc3_:XML = StoryDataControl.getInstance().getAnimation(_loc2_);
         if(_loc3_ == null)
         {
            _loc4_ = toXml();
            _loc4_.@id = _loc2_;
            StoryDataControl.getInstance().saveXML(_loc4_);
            updateActionContent(_loc2_);
            PromptControl.getInstance().debugText("生成了动作ID：" + _loc2_ + "请在下面填好数据后保存");
         }
         else
         {
            PromptControl.getInstance().debugText("动作ID：" + _loc2_ + "已经存在了哦，请用其它ID");
         }
      }
      
      private function toXml() : XML
      {
         var _loc2_:* = null;
         var _loc3_:String = "<item ";
         for each(var _loc1_:NewStoryVar in m_vecVars)
         {
            _loc3_ += _loc1_.strKey + "=\'" + _loc1_.getValue() + "\'";
         }
         _loc3_ += " />";
         return new XML(_loc3_);
      }
      
      private function onToXML(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = "";
         for each(var _loc2_:NewStoryVar in m_vecVars)
         {
            _loc3_ = _loc2_.strKey;
            _loc4_ += _loc3_ + "=" + _loc2_.getValue() + "\n";
         }
         NewStoryEditerControl.getInstance().onUpdateXMLContent(_loc4_);
      }
   }
}

