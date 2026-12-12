package newFunc.beastWordMap.normalActivity
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.beastWordMap.BeastWorldControl;
   import newFunc.beastWordMap.BeastWorldSend;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   import wx.events.ItemClickEvent;
   
   public class TaskPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_page:int = 5;
      
      private var taskList:Array;
      
      private var taskBtnList:Array;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int = 1;
      
      private var m_showArr:Array;
      
      public function TaskPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:TextField = null;
         var _loc5_:TextField = null;
         var _loc7_:F_absGrid = null;
         var _loc6_:MovieClip = null;
         var _loc1_:F_button = null;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_content["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_content["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_content["fla_btnPage3"]);
         m_tabBar.setButtonVisible(2,false);
         m_tabBar.setButtonVisible(3,false);
         m_tabBar.addEventListener("itemClick",onItemClick);
         taskList = [];
         taskBtnList = [];
         _loc4_ = 0;
         while(_loc4_ < m_page)
         {
            _loc3_ = m_content["fla_taskItem" + _loc4_];
            _loc2_ = _loc3_["fla_textDesc"];
            _loc5_ = _loc3_["fla_textProgress"];
            _loc7_ = new F_absGrid(0,_loc3_["fla_grid"]);
            _loc6_ = _loc3_["fla_mcHad"];
            taskList.push([_loc3_,_loc2_,_loc5_,_loc7_,_loc6_]);
            _loc1_ = new F_button(_loc3_["fla_btnGet"]);
            _loc1_.addEventListener("click",onGet);
            taskBtnList.push(_loc1_);
            _loc4_++;
         }
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         var _loc2_:int = taskBtnList.indexOf(F_button(param1.currentTarget));
         BeastWorldSend.requestBeastRankTaskReward(m_showArr[_loc2_][1]);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      public function update() : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc7_:PropBaseData = null;
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         var _loc3_:Array = BeastWorldControl.getInstance().m_taskArr;
         m_showArr = [];
         if(_loc3_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               if(m_currentPage == _loc3_[_loc6_][0])
               {
                  m_showArr.push(_loc3_[_loc6_]);
               }
               _loc6_++;
            }
         }
         _loc5_ = 0;
         while(_loc5_ < m_page)
         {
            if(m_showArr.length)
            {
               taskList[_loc5_][0].visible = true;
               _loc1_ = BeastWorldControl.getInstance().getTaskCFG(m_showArr[_loc5_][1]);
               taskList[_loc5_][1].text = _loc1_["Desc"];
               _loc2_ = int(_loc1_["Progress"]);
               taskList[_loc5_][2].text = m_showArr[_loc5_][2] + "/" + _loc2_;
               _loc4_ = StringUtil.extractStringToArray(_loc1_["RewardList"]);
               _loc7_ = GameData.g_propList.getProp(_loc4_[0]);
               _loc7_.curHeapNum = _loc4_[1];
               if(_loc4_[2] == 1)
               {
                  _loc7_.quality = 4;
               }
               taskList[_loc5_][3].addOrUpdateIcon(_loc7_);
               if(m_showArr[_loc5_][2] < _loc2_)
               {
                  taskBtnList[_loc5_].enabled = false;
               }
               else
               {
                  taskBtnList[_loc5_].enabled = true;
               }
               if(m_showArr[_loc5_][3] == 1)
               {
                  taskList[_loc5_][4].visible = true;
               }
               else
               {
                  taskList[_loc5_][4].visible = false;
               }
            }
            else
            {
               taskList[_loc5_][0].visible = false;
            }
            _loc5_++;
         }
      }
   }
}

