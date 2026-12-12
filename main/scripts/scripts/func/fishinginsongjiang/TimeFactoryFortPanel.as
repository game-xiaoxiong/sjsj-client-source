package func.fishinginsongjiang
{
   import cookie.CacheData;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class TimeFactoryFortPanel extends CommonWindow
   {
      
      private static const PASS_ID:Array = [180312,180322,180332,180342,180352,180362,180372];
      
      private var m_pointVec:Vector.<SimpleButton>;
      
      private var m_data:Array = [];
      
      public function TimeFactoryFortPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc4_:SimpleButton = null;
         var _loc1_:F_itemTip = null;
         var _loc2_:AdventureData = null;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         m_pointVec = new Vector.<SimpleButton>();
         _loc3_ = 1;
         while(_loc3_ < 8)
         {
            _loc4_ = m_mainView["fla_btn_" + _loc3_];
            _loc1_ = new F_itemTip(_loc4_);
            _loc1_.tipWidth = 100;
            _loc2_ = AdventureModel.getInstance().getDataById(PASS_ID[_loc3_ - 1]);
            _loc1_.tipContent = _loc2_.passName;
            m_pointVec.push(_loc4_);
            _loc4_.addEventListener("click",onClickPoint);
            _loc3_++;
         }
         update(this.m_data);
      }
      
      private function onClickPoint(param1:MouseEvent) : void
      {
         var _loc4_:AdventureData = null;
         var _loc2_:String = param1.currentTarget.name;
         var _loc5_:int = int(_loc2_.split("_")[2]);
         _loc5_ = _loc5_ - 1;
         if(this.m_data[_loc5_] == 0)
         {
            PromptControl.getInstance().autoDestroyText("每天开启2个副本点，请明天再来");
            return;
         }
         if(_loc5_ > 0)
         {
            _loc4_ = AdventureModel.getInstance().getDataById(PASS_ID[_loc5_ - 1]);
            if(!_loc4_.clearStatus)
            {
               PromptControl.getInstance().autoDestroyText("需通关前置副本-" + _loc4_.passName + "才能挑战");
               return;
            }
         }
         var _loc3_:AdventureData = AdventureModel.getInstance().getDataById(PASS_ID[_loc5_]);
         if(!_loc3_)
         {
            PromptControl.getInstance().autoDestroyText("副本配置不存在");
            return;
         }
         AdventureMapContorl.getInstance().openToPass(_loc3_.id);
         this.hide();
      }
      
      public function update(param1:Array) : void
      {
         var _loc2_:SimpleButton = null;
         var _loc3_:int = 0;
         if(CacheData.getInstance().getCache("NEWSTORY_SHIGUANG") != 2)
         {
            NewStoryModule.getInstance().startStory(300691);
            CacheData.getInstance().setCache("NEWSTORY_SHIGUANG",2);
         }
         m_data = param1;
         if(m_mainView)
         {
            _loc3_ = 0;
            while(_loc3_ < m_pointVec.length)
            {
               _loc2_ = m_pointVec[_loc3_];
               if(_loc2_)
               {
                  _loc2_.filters = ColorTool.FILTER_GREY_COLOR;
                  if(this.m_data[_loc3_] && this.m_data[_loc3_] == 1)
                  {
                     _loc2_.filters = null;
                  }
               }
               _loc3_++;
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TimeFactoryFort";
         mainViewClass = "TimeFactoryFortPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

