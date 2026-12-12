package debuge.newstoryediter
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryDataControl;
   import ui.story.NewStoryDialogData;
   import ui.story.StoryDataControl;
   import uiComponent.button.F_button;
   
   public class NewStoryContent
   {
      
      private const m_arrVar:Object = {"Animation":"animationArr"};
      
      private var m_mcView:MovieClip;
      
      private var m_btnEndtor:F_button;
      
      private var m_vecVars:Vector.<NewStoryVar>;
      
      private var m_strKey:String;
      
      private var m_btnSave:F_button;
      
      private var m_iStoryId:int;
      
      private var m_iStep:int;
      
      public function NewStoryContent(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initContent();
      }
      
      private function initContent() : void
      {
         var _loc1_:NewStoryVar = null;
         m_btnEndtor = new F_button(m_mcView["fla_btnEditor"]);
         m_btnEndtor.addEventListener("click",onCLick);
         m_vecVars = new Vector.<NewStoryVar>();
         var _loc2_:int = 0;
         for(var _loc3_:String in m_arrVar)
         {
            _loc1_ = new NewStoryVar();
            m_vecVars.push(_loc1_);
            _loc1_.initVar(_loc3_,m_arrVar[_loc3_]);
            _loc1_.y = _loc2_ * 40;
            m_mcView.addChild(_loc1_);
            _loc2_++;
         }
         m_mcView["fla_mcBG"].height = _loc2_ * 40;
         m_btnSave = new F_button(m_mcView["fla_btnSave"]);
         m_btnSave.addEventListener("click",onSaveCLick);
      }
      
      private function onCLick(param1:MouseEvent) : void
      {
         NewStoryEditerControl.getInstance().onUpdateAction(m_strKey);
      }
      
      public function updateContent(param1:int, param2:int) : void
      {
         var _loc5_:String = null;
         var _loc4_:NewStoryDialogData = NewStoryDataControl.getInstance().getStoryStep(param1,param2);
         if(_loc4_ == null)
         {
            PromptControl.getInstance().debugText("没这步剧情哦");
            return;
         }
         for each(var _loc3_:NewStoryVar in m_vecVars)
         {
            _loc5_ = _loc3_.strKey;
            _loc3_.updateVar(_loc4_[_loc5_]);
         }
         m_iStoryId = param1;
         m_iStep = param2;
         m_strKey = _loc4_["animationArr"];
      }
      
      private function onSaveCLick(param1:MouseEvent) : void
      {
         var _loc7_:String = null;
         var _loc2_:XML = null;
         var _loc5_:String = "";
         for each(var _loc4_:NewStoryVar in m_vecVars)
         {
            _loc7_ = _loc4_.strKey;
            if(_loc7_ == "animationArr")
            {
               _loc5_ = _loc4_.getValue();
            }
         }
         var _loc3_:Array = _loc5_.split(/,/);
         for each(var _loc8_:int in _loc3_)
         {
            if(_loc8_ != 0)
            {
               _loc2_ = StoryDataControl.getInstance().getAnimation(_loc8_);
               if(_loc2_ == null)
               {
                  PromptControl.getInstance().debugText("动作ID：" + _loc8_ + "不存在哦，请编辑后再增加这个动作哦");
                  return;
               }
            }
         }
         var _loc6_:NewStoryDialogData = NewStoryDataControl.getInstance().getStoryStep(m_iStoryId,m_iStep);
         _loc6_["animationArr"] = _loc5_;
         PromptControl.getInstance().debugText("动作ID：" + _loc8_ + "保存成功，可以点击预览进行查看效果了哦");
         NewStoryEditerControl.getInstance().onUpdateStoryStep(m_iStep);
      }
   }
}

