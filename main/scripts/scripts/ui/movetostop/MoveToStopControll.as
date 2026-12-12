package ui.movetostop
{
   import cfg.Global;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitMoveToStop;
   import control.room.PK2SwitchServerControl;
   import data.GameData;
   import data.ServerList;
   import net.protocol.movetostop.MoveToStopSend;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class MoveToStopControll
   {
      
      private static var m_instance:MoveToStopControll;
      
      private var m_xmlInfo:Object;
      
      private var m_moveToStopPanel:MoveToStopPanel;
      
      private var m_isMoveToStopSwitchServer:Boolean;
      
      private var m_moveToStopTips:MoveToStopTip;
      
      private var _m_m_isMatch:Boolean;
      
      private var m_isRequestMatch:Boolean;
      
      private var _m_iTodayJoinNum:int = 0;
      
      private var m_isMoveToStopPass:Boolean;
      
      private var m_iFreezeTstamp:Number = 0;
      
      private var m_iNextTstamp:Number = 0;
      
      private var m_arrEvaluateData:Array = [];
      
      private var m_panelEvaluate:MoveToStopEvaluatePanel;
      
      private var m_limitBuff:BuffLimitMoveToStop;
      
      public function MoveToStopControll()
      {
         super();
         m_xmlInfo = Global.g_ResourcesManager.getResXMLObject("propMoveToStopReward");
      }
      
      public static function get instance() : MoveToStopControll
      {
         if(m_instance == null)
         {
            m_instance = new MoveToStopControll();
         }
         return m_instance;
      }
      
      private function getXMLItemByIndex(param1:int) : Object
      {
         var _loc4_:int = 0;
         var _loc2_:* = null;
         for each(var _loc3_:Object in m_xmlInfo)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_.Index);
               if(_loc4_ == param1)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function getStringByIndexAndKey(param1:int, param2:String) : String
      {
         var _loc3_:Object = getXMLItemByIndex(param1);
         if(_loc3_ == null)
         {
            PromptControl.getInstance().debugText("数据有问题啊");
            return "";
         }
         return String(_loc3_[param2]);
      }
      
      public function onOpenMoveToStopPanle() : void
      {
         if(m_moveToStopPanel == null)
         {
            m_moveToStopPanel = new MoveToStopPanel();
         }
         if(!m_moveToStopPanel.isPopUp)
         {
            m_moveToStopPanel.show();
         }
         MoveToStopSend.requestMoveToStopData();
         isRequestMatch = false;
         isMatch = false;
      }
      
      public function onCloseMoveToStopPanel() : void
      {
         if(m_moveToStopPanel == null)
         {
            return;
         }
         m_moveToStopPanel.hide();
      }
      
      public function startMoveToStopMatchs() : void
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc1_:String = _loc2_.fullYear + "/" + (_loc2_.monthUTC + 1) + "/" + _loc2_.date;
         var _loc3_:Boolean = !DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 1:00:00");
         var _loc4_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 20:00:00"));
         if(_loc3_ || _loc4_)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("活动时间：1:00-20:00");
            return;
         }
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            showTip();
            return;
         }
         if(ServerList.lineId > 600)
         {
            sendMsgMatch();
         }
         else
         {
            PK2SwitchServerControl.getInstance().requestCalculate(0,2);
            m_isMoveToStopSwitchServer = true;
         }
      }
      
      public function sendMsgMatch() : void
      {
         m_isMoveToStopSwitchServer = false;
         MoveToStopSend.requestMatch();
         isMatch = true;
      }
      
      public function set isMoveToStopSwitchServer(param1:Boolean) : void
      {
         m_isMoveToStopSwitchServer = param1;
      }
      
      public function get isMoveToStopSwitchServer() : Boolean
      {
         return m_isMoveToStopSwitchServer;
      }
      
      private function showTip() : void
      {
         if(m_moveToStopTips == null)
         {
            m_moveToStopTips = new MoveToStopTip();
         }
         m_moveToStopTips.show();
      }
      
      public function get isMatch() : Boolean
      {
         return _m_m_isMatch;
      }
      
      public function set isMatch(param1:Boolean) : void
      {
         _m_m_isMatch = param1;
         if(m_moveToStopPanel && m_moveToStopPanel.isPopUp)
         {
            m_moveToStopPanel.comeInRoom();
         }
      }
      
      public function get isRequestMatch() : Boolean
      {
         return m_isRequestMatch;
      }
      
      public function set isRequestMatch(param1:Boolean) : void
      {
         if(m_isRequestMatch)
         {
            startMoveToStopMatchs();
         }
         m_isRequestMatch = param1;
      }
      
      public function get iTodayJoinNum() : int
      {
         return 3 - _m_iTodayJoinNum;
      }
      
      public function set iTodayJoinNum(param1:int) : void
      {
         _m_iTodayJoinNum = param1;
         if(m_moveToStopPanel && m_moveToStopPanel.isPopUp)
         {
            m_moveToStopPanel.comeInRoom();
         }
      }
      
      public function get isMoveToStopPass() : Boolean
      {
         return m_isMoveToStopPass;
      }
      
      public function set isMoveToStopPass(param1:Boolean) : void
      {
         m_isMoveToStopPass = param1;
      }
      
      public function updateTsTamp(param1:int, param2:int) : void
      {
         m_iFreezeTstamp = param1 + 1.2;
         m_iNextTstamp = param2 - 0.8;
      }
      
      public function get iFreezeTstamp() : Number
      {
         return m_iFreezeTstamp;
      }
      
      public function get iNextTstamp() : Number
      {
         return m_iNextTstamp;
      }
      
      public function get arrEvaluateData() : Array
      {
         return m_arrEvaluateData;
      }
      
      public function set arrEvaluateData(param1:Array) : void
      {
         m_arrEvaluateData = param1;
         showMoveToStopEvaluate();
      }
      
      public function showMoveToStopEvaluate() : void
      {
         if(m_panelEvaluate == null)
         {
            m_panelEvaluate = new MoveToStopEvaluatePanel();
         }
         if(m_panelEvaluate.isPopUp)
         {
            return;
         }
         m_panelEvaluate.show();
         m_panelEvaluate.play();
      }
      
      public function hideMoveToStopEvaluate() : void
      {
         if(m_panelEvaluate == null)
         {
            return;
         }
         m_panelEvaluate.hide();
      }
      
      public function testBUff() : void
      {
         m_limitBuff = new BuffLimitMoveToStop(GameData.me);
         BuffControl.getInstance().addClientBuff(m_limitBuff,GameData.me.id);
      }
   }
}

