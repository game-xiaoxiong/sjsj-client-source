package newFunc.lvBuActivity
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import cookie.CacheData;
   import net.protocol.starImage.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.story.NewStoryModule;
   
   public class LvBuActivityControl
   {
      
      private static var m_instance:LvBuActivityControl;
      
      private var m_panel:LvBuActivityPanel;
      
      private var m_taskPanel:LvBuActivityTaskPanel;
      
      public var propNum:int;
      
      public var index:int;
      
      public var step:int;
      
      public var point:int;
      
      public var rewardProp:int;
      
      public var progress:int;
      
      public var isReward:int;
      
      public var m_walking:Boolean = false;
      
      public var callBack:Boolean = false;
      
      private var g_exchangeArr:Array;
      
      public function LvBuActivityControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initConfig();
      }
      
      public static function getInstance() : LvBuActivityControl
      {
         if(!m_instance)
         {
            m_instance = new LvBuActivityControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new LvBuActivityPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            if(LvBuActivityControl.getInstance().checkShowNewStory(300441))
            {
               NewStoryModule.getInstance().startStory(300441);
               CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",300441);
            }
         }
         LvBuActivitySend.requestRescueGhostData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function close() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function updatePoint() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.onStartWalk();
         }
      }
      
      public function checkShowNewStory(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:Array = CacheData.getInstance().getCacheNewStory("NEWSTORYARRAY");
         if(_loc3_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               if(_loc3_[_loc2_] == param1)
               {
                  return false;
               }
               _loc2_++;
            }
         }
         return true;
      }
      
      public function checkAdenture() : void
      {
         var _prompt:PromptMsgCanCallBack;
         var onOk:* = function():void
         {
            close();
            AdventureMapContorl.getInstance().openToPass(int(_data["EvenRet"]));
         };
         m_walking = false;
         var _data:Object = LvBuActivityControl.getInstance().getDataByLayerAndPoint(step + 1,point + 1);
         if(_data && _data["Event"] == 1)
         {
            _prompt = new PromptMsgCanCallBack("您在路上遇到了一个随机事件，请进入挑战通关后才能继续冒险哦！（失败则后退一步）","提示",1,onOk);
            _prompt.yesLabel = "挑战";
            PromptWindowControl.getInstance().prompt(_prompt);
         }
      }
      
      public function openTaskPanel() : void
      {
         if(!m_taskPanel)
         {
            m_taskPanel = new LvBuActivityTaskPanel();
         }
         if(!m_taskPanel.isPopUp)
         {
            m_taskPanel.show();
         }
         Send.sendStarImageInfo();
      }
      
      public function updateTaskPanel() : void
      {
         if(m_taskPanel)
         {
            m_taskPanel.update();
         }
      }
      
      public function closeTaskPanel() : void
      {
         if(m_taskPanel)
         {
            m_taskPanel.hide();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propRescueGhost");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getDataByLayerAndPoint(param1:int, param2:int) : Object
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc3_:Object in g_exchangeArr)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_["Layer"]);
               if(_loc4_ == param1)
               {
                  _loc5_ = int(_loc3_["Point"]);
                  if(param2 == _loc5_)
                  {
                     return _loc3_;
                  }
               }
            }
         }
         return null;
      }
   }
}

