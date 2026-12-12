package func.tenguCity.ui
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.DelayManage;
   import cookie.CacheData;
   import flash.display.MovieClip;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import func.mission.MissionModule;
   import func.tenguCity.TenguCityModule;
   import func.tenguCity.data.TenguCityData;
   import ui.adventure.AdventureMapContorl;
   import ui.loading.FightLoadingControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import uiComponent.window.F_window;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class TenguCityTestView extends F_window
   {
      
      private var m_txtTest:TextField;
      
      private var m_txtInput:TextField;
      
      private var m_buildingStatusVec:Vector.<int>;
      
      private var m_data:TenguCityData;
      
      private var m_dialogIndex:int;
      
      private var m_callback:Function;
      
      public function TenguCityTestView()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 1;
         isExclusive = true;
         exclusiveType = 1;
         m_resourceList = ["TenguCity"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateWhenShow();
      }
      
      public function showDialog(param1:int, param2:Boolean = false, param3:Function = null) : void
      {
         m_callback = param3;
         MissionModule.getInstance().taskListVisible = false;
         Global.g_LocalEvents.addEventListener("STORY_OVER",onStoryOver);
         m_dialogIndex = param1;
         if(param2)
         {
            FightLoadingControl.getInstance().type = 1;
            FightLoadingControl.getInstance().start(fightLoadingComplete);
         }
         else
         {
            NewStoryModule.getInstance().startStory(param1);
         }
      }
      
      private function onStoryOver(param1:NewStoryEvent) : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            MissionModule.getInstance().taskListVisible = true;
            Global.g_LocalEvents.removeEventListener("STORY_OVER",onStoryOver);
            if(m_callback != null)
            {
               m_callback();
            }
         }
      }
      
      private function fightLoadingComplete() : void
      {
         NewStoryModule.getInstance().startStory(m_dialogIndex);
      }
      
      private function updateWhenShow() : void
      {
         setText("show");
         getProgressInfo();
         DelayManage.getInstance().doDelay(120,onAddFocus);
      }
      
      private function checkPlayStory() : void
      {
         if(m_data.progressId > CacheData.getInstance().tenguStoryIndex)
         {
            showDialog(m_data.storyId,false,null);
            CacheData.getInstance().tenguStoryIndex = m_data.progressId;
            return;
         }
         setText("这动画已经播过了");
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("TenguCity_TestView_Mc") as MovieClip;
         this.initName();
         m_data = TenguCityModule.getInstance().tenguCityData;
         super.createChildren();
         updateWhenShow();
         DelayManage.getInstance().doDelay(120,onAddFocus);
      }
      
      private function onAddFocus() : void
      {
         stage.focus = m_txtInput;
      }
      
      private function initName() : void
      {
         m_txtTest = m_mainView["fla_txtTest"];
         m_txtInput = m_mainView["fla_txtInput"];
         m_txtInput.text = "";
         m_txtInput.multiline = false;
         m_txtInput.wordWrap = false;
         m_txtInput.addEventListener("keyDown",onInputDown);
         setText("createChildren 天狗之城界面打开");
         setText("命令: exit;checkProgress;click [arg1];playStory");
      }
      
      protected function onInputDown(param1:KeyboardEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         param1.stopImmediatePropagation();
         if(param1.keyCode == 13)
         {
            _loc2_ = cleanString(m_txtInput.text);
            m_txtInput.text = "";
            _loc3_ = StringUtil.extractStringToArray(_loc2_," ");
            doSomethingByCommand(_loc3_);
         }
      }
      
      private function cleanString(param1:String) : String
      {
         param1.replace(/([.\n\r]+)/i,"");
         return param1;
      }
      
      private function doSomethingByCommand(param1:Array) : void
      {
         switch(param1[0])
         {
            case "exit":
               this.hide();
               break;
            case "checkProgress":
               getProgressInfo();
               break;
            case "click":
               enterPass(int(param1[1]));
               break;
            case "playStory":
               checkPlayStory();
         }
      }
      
      private function enterPass(param1:int) : void
      {
         if(param1 == TenguCityModule.getInstance().tenguCityData.buildingId)
         {
            AdventureMapContorl.getInstance().openToPass(TenguCityModule.getInstance().tenguCityData.passId);
         }
         else if(param1 > TenguCityModule.getInstance().tenguCityData.buildingId)
         {
            setText("进度未到");
         }
         else if(param1 < TenguCityModule.getInstance().tenguCityData.buildingId)
         {
            setText("已攻陷");
         }
      }
      
      private function getProgressInfo() : void
      {
         setText("当前时间：" + DateManage.getInstance().getTime().toString());
         setText("当前进度：" + m_data.progressValue);
         setText("当前进度ID：" + m_data.progressId);
         setText("受攻击建筑：" + m_data.buildingId);
         setText("副本ID:" + m_data.passId);
         setText("剧情ID:" + m_data.storyId);
      }
      
      private function setText(param1:String) : void
      {
         m_txtTest.appendText(param1 + "\n");
      }
   }
}

