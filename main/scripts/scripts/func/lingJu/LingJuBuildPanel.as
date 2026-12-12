package func.lingJu
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class LingJuBuildPanel extends CommonWindow
   {
      
      private var m_btnExchange:F_button;
      
      private var m_TextLable:F_label;
      
      private var m_headHolderVec:Vector.<F_absGrid> = new Vector.<F_absGrid>();
      
      private var m_gridVec:Vector.<F_absGrid> = new Vector.<F_absGrid>();
      
      private var costlist:Array = [0,0,0,0,0,0,0,0];
      
      private var costTimeList:Array = [0,0,0];
      
      private var m_arr:Array;
      
      public function LingJuBuildPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:F_absGrid = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_btnExchange = new F_button(m_mainView["fla_btnGo"]);
         m_btnExchange.addEventListener("click",onMouseClick);
         m_TextLable = new F_label(m_mainView["fla_TextLable"]);
         m_TextLable.bold = true;
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            if(_loc2_ < 3)
            {
               _loc1_ = new F_absGrid(_loc2_,m_mainView["fla_mcGrid" + _loc2_]);
               _loc1_.funClcik = OnGridClicked;
               m_gridVec.push(_loc1_);
            }
            _loc1_ = new F_absGrid(_loc2_,m_mainView["fla_prop" + _loc2_]);
            _loc1_.funClcik = OnGridDelete;
            m_headHolderVec.push(_loc1_);
            _loc2_++;
         }
         upDate();
      }
      
      private function checkPropNum(param1:int) : Boolean
      {
         if(m_arr[param1] > costTimeList[param1])
         {
            return true;
         }
         return false;
      }
      
      private function OnGridDelete(param1:int, param2:int) : void
      {
         costlist[param1] = 0;
         updateCost();
      }
      
      private function OnGridClicked(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:PropBaseData = null;
         if(checkPropNum(param1))
         {
            _loc4_ = 0;
            while(_loc4_ < costlist.length)
            {
               if(costlist[_loc4_] == 0)
               {
                  _loc3_ = GameData.g_propList.getProp(param2);
                  costlist[_loc4_] = _loc3_;
                  break;
               }
               _loc4_++;
            }
            updateCost();
         }
      }
      
      private function updateCost() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:F_absGrid = null;
         var _loc3_:int = 0;
         costTimeList = [0,0,0];
         var _loc5_:Array = LingJuControl.m_propList;
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            _loc1_ = m_headHolderVec[_loc3_];
            if(costlist[_loc3_] != 0 && costlist[_loc3_] != null)
            {
               _loc2_ = costlist[_loc3_];
               _loc2_.quality = 1;
               _loc1_.buttonMode = true;
               switch(_loc2_.id)
               {
                  case _loc5_[0]:
                     var _loc6_:* = 0;
                     var _loc7_:* = costTimeList[_loc6_] + 1;
                     costTimeList[_loc6_] = _loc7_;
                     break;
                  case _loc5_[1]:
                     _loc7_ = 1;
                     _loc6_ = costTimeList[_loc7_] + 1;
                     costTimeList[_loc7_] = _loc6_;
                     break;
                  case _loc5_[2]:
                     _loc6_ = 2;
                     _loc7_ = costTimeList[_loc6_] + 1;
                     costTimeList[_loc6_] = _loc7_;
               }
            }
            else
            {
               _loc2_ = null;
               _loc1_.buttonMode = false;
            }
            _loc1_.addOrUpdateIcon(_loc2_,6,true);
            _loc3_++;
         }
         var _loc4_:int = LingJuControl.getInstance().getRemainTime(costTimeList);
         m_TextLable.text = "预计需要修建" + _loc4_ + "分钟";
         if(_loc4_ != 0)
         {
            m_btnExchange.enabled = true;
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         LingJuSend.requestBuildPlatform(costTimeList);
         hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "LingJuActivity";
         mainViewClass = "LingJuBuildPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         var _loc1_:int = 0;
         super.hide();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_headHolderVec[_loc1_].addOrUpdateIcon(null,6,true);
            _loc1_++;
         }
         costlist = [0,0,0,0,0,0,0,0];
         costTimeList = [0,0,0];
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         upDate();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         upDate();
      }
      
      private function upDate() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBaseData = null;
         if(!m_mainView)
         {
            return;
         }
         m_btnExchange.enabled = false;
         m_TextLable.text = "请选择材料";
         m_arr = LingJuControl.m_arr;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = GameData.g_propList.getProp(LingJuControl.m_propList[_loc2_]);
            if(m_arr[_loc2_] == 0)
            {
               m_gridVec[_loc2_].enabled = false;
               m_gridVec[_loc2_].buttonMode = false;
            }
            else
            {
               _loc1_.curHeapNum = m_arr[_loc2_];
               m_gridVec[_loc2_].enabled = true;
               m_gridVec[_loc2_].buttonMode = true;
            }
            m_gridVec[_loc2_].addOrUpdateIcon(_loc1_);
            _loc2_++;
         }
      }
   }
}

