package func.emojiSystem
{
   import Loading.LoadingConf;
   import cfg.Global;
   import data.GameData;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   import utils.SharedUtilRoot;
   
   public class EmojiSystemControl
   {
      
      private static var m_instance:EmojiSystemControl;
      
      public static var m_btnWEmojiId:int;
      
      public static var m_btnAEmojiId:int;
      
      public static var m_btnSEmojiId:int;
      
      public static var m_btnDEmojiId:int;
      
      public static var changeId:int = -1;
      
      public static var Selected:Boolean = false;
      
      public var lastPlayTime:int = 0;
      
      private var m_panel:EmojiSystemPanel;
      
      private var m_select:int = 1;
      
      private var emojiArr:Array;
      
      private var _data:EmojiSystemData;
      
      private var emojiData:Object;
      
      public function EmojiSystemControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         var _loc1_:String = SharedUtilRoot.read("EMOJI_OPEN_" + GameData.me.id);
         if(_loc1_)
         {
            m_select = int(_loc1_);
         }
         initData();
         receiveData();
      }
      
      public static function getInstance() : EmojiSystemControl
      {
         if(!m_instance)
         {
            m_instance = new EmojiSystemControl();
         }
         return m_instance;
      }
      
      public function set selected(param1:int) : void
      {
         m_select = param1;
         SharedUtilRoot.write("EMOJI_OPEN_" + GameData.me.id,param1);
      }
      
      public function get selected() : int
      {
         return m_select;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new EmojiSystemPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         EmojiSystemSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function clickChange(param1:int) : void
      {
         if(param1 == m_btnWEmojiId)
         {
            m_btnWEmojiId = 0;
         }
         if(param1 == m_btnAEmojiId)
         {
            m_btnAEmojiId = 0;
         }
         if(param1 == m_btnSEmojiId)
         {
            m_btnSEmojiId = 0;
         }
         if(param1 == m_btnDEmojiId)
         {
            m_btnDEmojiId = 0;
         }
         switch(changeId)
         {
            case 0:
               m_btnWEmojiId = param1;
               break;
            case 1:
               m_btnAEmojiId = param1;
               break;
            case 2:
               m_btnSEmojiId = param1;
               break;
            case 3:
               m_btnDEmojiId = param1;
         }
         changeId = -1;
         EmojiSystemSend.requestUseReward(m_btnWEmojiId,m_btnAEmojiId,m_btnSEmojiId,m_btnDEmojiId);
      }
      
      private function initData() : void
      {
         emojiData = Global.g_ResourcesManager.getResXMLObject("propEmoji");
      }
      
      public function getEmojiDataByNationAndIndex(param1:int, param2:int) : EmojiSystemData
      {
         if(emojiArr)
         {
            if(emojiArr[param1])
            {
               if(emojiArr[param1][param2])
               {
                  return emojiArr[param1][param2];
               }
            }
         }
         return null;
      }
      
      public function getLengthByNation(param1:int) : int
      {
         if(emojiArr)
         {
            if(emojiArr[param1])
            {
               return (emojiArr[param1] as Array).length;
            }
         }
         return 0;
      }
      
      public function receiveData(param1:Array = null, param2:Array = null) : void
      {
         var _loc5_:int = 0;
         var _loc3_:EmojiSystemData = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         if(!emojiArr)
         {
            initData();
         }
         emojiArr = [];
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            emojiArr[_loc5_] = [];
            _loc5_++;
         }
         for each(var _loc4_:Object in emojiData)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc3_ = new EmojiSystemData();
               _loc3_.Id = _loc4_.Id;
               _loc3_.Type = _loc4_.Type;
               _loc3_.MallId = _loc4_.MallId;
               _loc3_.Desc = _loc4_.Desc;
               _loc3_.BuffId = _loc4_.BuffId;
               _loc3_.timeMark = _loc4_.Time;
               _loc3_.priority = _loc4_.Priority;
               _loc3_.own = 4;
               _loc3_.times = 0;
               if(param2)
               {
                  _loc7_ = 0;
                  while(_loc7_ < param2.length)
                  {
                     if(_loc3_.Id == param2[_loc7_][0])
                     {
                        if(param2[_loc7_][1] == 0)
                        {
                           _loc3_.own = 3;
                        }
                        else
                        {
                           _loc3_.own = 2;
                           _loc3_.times = param2[_loc7_][1];
                        }
                     }
                     _loc7_++;
                  }
               }
               if(param1)
               {
                  _loc8_ = 0;
                  while(_loc8_ < param1.length)
                  {
                     if(_loc3_.Id == param1[_loc8_])
                     {
                        _loc3_.own = 1;
                     }
                     m_btnWEmojiId = param1[0];
                     m_btnAEmojiId = param1[1];
                     m_btnSEmojiId = param1[2];
                     m_btnDEmojiId = param1[3];
                     _loc8_++;
                  }
               }
               (emojiArr[0] as Array).push(_loc3_);
               (emojiArr[_loc3_.Type] as Array).push(_loc3_);
            }
         }
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            emojiArr[_loc6_].sort(compare);
            _loc6_++;
         }
      }
      
      private function compare(param1:Array, param2:Array) : int
      {
         var _loc4_:int = int(param1.own);
         var _loc3_:int = int(param2.own);
         if(_loc4_ == _loc3_)
         {
            return int(param2.priority) - int(param1.priority);
         }
         return _loc4_ - _loc3_;
      }
      
      public function getEmojiMovieId(param1:int) : int
      {
         var _loc2_:int = 0;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = m_btnWEmojiId;
               break;
            case 1:
               _loc2_ = m_btnAEmojiId;
               break;
            case 2:
               _loc2_ = m_btnSEmojiId;
               break;
            case 3:
               _loc2_ = m_btnDEmojiId;
         }
         return _loc2_;
      }
      
      public function getEmojiItemByIndex(param1:int) : int
      {
         var _loc2_:EmojiSystemData = null;
         var _loc5_:int = 0;
         var _loc4_:int = this.getEmojiMovieId(param1);
         for each(var _loc3_:Object in emojiData)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = new EmojiSystemData();
               if(_loc4_ == int(_loc3_.Id))
               {
                  _loc5_ = int(_loc3_.ItemId);
                  break;
               }
            }
         }
         return _loc5_;
      }
      
      public function checkInCoolTime() : Boolean
      {
         var _loc1_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc1_ - lastPlayTime < 5)
         {
            PromptControl.getInstance().autoDestroyText("表情播放冷却时间中");
            return true;
         }
         return false;
      }
      
      public function playEmoji(param1:int) : void
      {
         var _loc2_:int = 0;
         if(!LoadingConf.g_isMobile)
         {
            _loc2_ = this.getEmojiMovieId(param1);
            if(_loc2_ == 0)
            {
               PromptControl.getInstance().autoDestroyText("当前快捷键未设置对应的表情");
               return;
            }
            EmojiSystemSend.requestUseEmoji(param1);
         }
      }
   }
}

