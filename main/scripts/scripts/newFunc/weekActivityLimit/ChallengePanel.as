package newFunc.weekActivityLimit
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   
   public class ChallengePanel extends CommonWindow
   {
      
      private static const ITEM_COUNT:int = 5;
      
      private var m_mainView:MovieClip;
      
      private var m_index:int;
      
      private var rewardIdList:Array = [[30453,1],[30454,1],[30455,1],[30456,1],[30457,1]];
      
      private var PASSID:Array = [];
      
      private var rewardTageList:Array = [100,400,800,1200,1600];
      
      private var m_gridList:Vector.<F_absGrid>;
      
      private var m_gunziEffVec:Vector.<MovieClip>;
      
      private var m_redPointVec:Vector.<MovieClip>;
      
      private var m_hadVec:Vector.<MovieClip>;
      
      private var m_itemVec:Vector.<ChallengeItem>;
      
      private var m_score:TextField;
      
      public function ChallengePanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         m_score = m_mainView["fla_txtScore"];
         m_score.text = "0";
         m_gridList = new Vector.<F_absGrid>();
         m_gunziEffVec = new Vector.<MovieClip>();
         m_redPointVec = new Vector.<MovieClip>();
         m_hadVec = new Vector.<MovieClip>();
         m_itemVec = new Vector.<ChallengeItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            if(_loc1_ < 5)
            {
               m_gridList.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
               m_gridList[_loc1_].enabled = true;
               m_gridList[_loc1_].buttonMode = true;
               _loc2_ = GameData.g_propList.getProp(rewardIdList[_loc1_][0]);
               _loc2_.curHeapNum = rewardIdList[_loc1_][1];
               m_gridList[_loc1_].addOrUpdateIcon(_loc2_);
               m_gridList[_loc1_].addEventListener("click",onGridClick);
               m_gridList[_loc1_].content.filters = ColorTool.FILTER_GREY_COLOR;
               m_gunziEffVec.push(m_mainView["fla_mcEffect" + _loc1_]);
               m_gunziEffVec[_loc1_].gotoAndStop(1);
               m_redPointVec.push(m_mainView["fla_mcRedPoint" + _loc1_]);
               m_redPointVec[_loc1_].visible = false;
               m_hadVec.push(m_mainView["fla_mcHasGet" + _loc1_]);
               m_hadVec[_loc1_].visible = false;
            }
            m_itemVec.push(new ChallengeItem(m_mainView["fla_mcItem" + (_loc1_ + 1)] as MovieClip,this,_loc1_ + 1));
            _loc1_++;
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         this.m_mainView.visible = param1;
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gridList.indexOf(F_absGrid(param1.currentTarget));
         m_index = _loc2_;
         WeekActivityLimitSend.requestChallengeRewardData(rewardTageList[m_index]);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < m_itemVec.length)
         {
            m_itemVec[_loc3_].update();
            _loc3_++;
         }
         var _loc5_:int = WeekActivityLimitControl.getInstance().m_challengeScore;
         var _loc1_:Array = [];
         _loc1_ = WeekActivityLimitControl.getInstance().m_challengeRewardArr;
         m_score.text = _loc5_;
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            _loc2_ = int(rewardTageList[_loc4_]);
            m_hadVec[_loc4_].visible = _loc1_[_loc2_];
            if(_loc2_ > _loc5_)
            {
               m_gunziEffVec[_loc4_].gotoAndStop(1);
               m_gridList[_loc4_].content.filters = ColorTool.FILTER_GREY_COLOR;
               m_redPointVec[_loc4_].visible = false;
            }
            else
            {
               m_gunziEffVec[_loc4_].gotoAndStop(2);
               m_gridList[_loc4_].content.filters = [];
               m_redPointVec[_loc4_].visible = !_loc1_[_loc2_];
            }
            _loc4_++;
         }
      }
   }
}

