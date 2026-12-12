package debuge
{
   import Loading.LoadingConf;
   import cfg.Global;
   import com.unicom.UnicomRateCount;
   import control.KeyControl;
   import control.effect.HitEffectControl;
   import control.load.LoadStatistic;
   import control.map.MapControl;
   import control.net.NetGameControl;
   import control.room.RoomControl;
   import control.ui.ChatControl;
   import control.ui.SocialControl;
   import cookie.CacheData;
   import data.GameData;
   import data.ServerList;
   import data.passData.PassData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.system.System;
   import flash.utils.ByteArray;
   import func.Poster.FirstRechargeControl;
   import func.miniGame.MiniGameModule;
   import func.mission.DataMissionControl;
   import func.traveler.TravelerControll;
   import net.BufferFactory;
   import net.SendData;
   import net.protocol.Msg;
   import ui.newGuide.NewGuideDataControl;
   import ui.newGuide.OneGuideData;
   import ui.prompt.PromptControl;
   import ui.room.Speed.SpeedRankDataControl;
   import ui.story.NewStoryModule;
   import ui.story.StoryAnimationControl;
   import utils.DateManage;
   import utils.SharedUtilRoot;
   
   public class DebugeClient
   {
      
      private static var cmdDic:Object;
      
      public function DebugeClient()
      {
         super();
      }
      
      private static function initCmdDic() : void
      {
         if(!cmdDic)
         {
            cmdDic = {};
            cmdDic["$sv"] = handleSetProp;
            cmdDic["$cg"] = handleClearGuide;
            cmdDic["$addStory"] = handleAddStory;
            cmdDic["$addTime"] = handleAddTime;
            cmdDic["$playAnimation"] = handlePlayAnimation;
            cmdDic["$playSkillAnimation"] = handlePlaySkillAnimation;
            cmdDic["$orbmentGuide"] = handleOrbmentGuide;
            cmdDic["$sendUnicomRate"] = sendUnicomRate;
            cmdDic["$receiveWaveMsg"] = receiveWaveMsg;
            cmdDic["$setMoveStep"] = setMoveStep;
            cmdDic["$debugText"] = setDebugText;
            cmdDic["$keyTime"] = setKeyTime;
            cmdDic["$showFashion"] = showFashion;
            cmdDic["$setDelay"] = setDelayTime;
            cmdDic["$clearCache"] = clearCache;
            cmdDic["$openLoadInfo"] = openLoadInfo;
            cmdDic["$closeLoadInfo"] = closeLoadInfo;
            cmdDic["$copyLoadInfo"] = copyLoadInfo;
            cmdDic["$enterRoom"] = requestEnterRoom;
            cmdDic["$createRoom"] = requestCreateRoom;
            cmdDic["$speedCompeteHistory"] = requestSpeedCompeteHistory;
            cmdDic["$showLine"] = showLine;
            cmdDic["$setSuit"] = setSuit;
            cmdDic["$finishMissionLine"] = finishMissionLine;
            cmdDic["$setEffectNum"] = setEffectNum;
            cmdDic["$setRequestFriListCD"] = setRequestFriListCD;
            cmdDic["$sendMsg"] = sendMsg;
            cmdDic["$sendMsgComplex"] = sendMsgComplex;
            cmdDic["$sendMsgTravler"] = sendMsgChangeTravler;
            cmdDic["$printCfg"] = printCfg;
            cmdDic["$getPassExp"] = getPassExp;
         }
      }
      
      public static function exeCmd(param1:Array) : void
      {
         var _loc2_:String = param1[0];
         if(!cmdDic)
         {
            initCmdDic();
         }
         if(cmdDic[_loc2_])
         {
            cmdDic[_loc2_](param1);
         }
      }
      
      private static function handleSetProp(param1:Array) : void
      {
         if(param1.length != 3)
         {
            return;
         }
         trace("handleSetProp:",param1[0],param1[1],param1[2]);
         GameData.me[param1[1]] = param1[2];
      }
      
      private static function handleClearGuide(param1:Array) : void
      {
         GameData.me.guideStep = 0;
      }
      
      private static function showFashion(param1:Array) : void
      {
         var fashionInfo:Object;
         var loader:Loader;
         var cmdArr:Array = param1;
         var loadCompleteHandle:* = function(param1:Event):void
         {
            var _loc2_:BitmapData = new BitmapData(loader.width,loader.height,true,0);
            _loc2_.draw(loader);
            var _loc3_:Bitmap = new Bitmap(_loc2_);
            Global.g_SceneManager.addChildToScene(_loc3_,10);
         };
         if(cmdArr.length != 2)
         {
            PromptControl.getInstance().autoDestroyText("指令不规范: $showFashion userAccount");
            return;
         }
         fashionInfo = SharedUtilRoot.readFashionInfo(cmdArr[1]);
         if(fashionInfo == null)
         {
            PromptControl.getInstance().autoDestroyText("账号的ShaoredObject时装信息不存在！");
            return;
         }
         PromptControl.getInstance().autoDestroyText("Fashion save size: " + (fashionInfo["img"] as ByteArray).bytesAvailable);
         loader = new Loader();
         loader.contentLoaderInfo.addEventListener("complete",loadCompleteHandle);
         loader.loadBytes(ByteArray(fashionInfo["img"]));
      }
      
      private static function handleAddStory(param1:Array) : void
      {
         NewStoryModule.getInstance().startStory(int(param1[1]));
      }
      
      private static function handleAddTime(param1:Array) : void
      {
         DateManage.getInstance().changeAddTime(int(param1[1]));
         FirstRechargeControl.getInstance().updateTime();
         ChatControl.getInstance().addChatStrMsg(DateManage.getInstance().getTime().toDateString() + " " + DateManage.getInstance().getTime().toTimeString());
      }
      
      private static function handlePlayAnimation(param1:Array) : void
      {
         StoryAnimationControl.getInstance().play(param1[1]);
      }
      
      private static function handlePlaySkillAnimation(param1:Array) : void
      {
         StoryAnimationControl.getInstance().playSkillByArray(["" + param1[1] + "," + param1[2] + "," + param1[3]]);
      }
      
      private static function handleOrbmentGuide(param1:Array) : void
      {
         if(param1.length < 3)
         {
            PromptControl.getInstance().autoDestroyText("指令不规范");
            return;
         }
         var _loc2_:OneGuideData = NewGuideDataControl.getInstance().getOrbmentData(param1[1]);
         if(_loc2_)
         {
            switch(int(param1[2]) - 1)
            {
               case 0:
                  if(param1.length < 7)
                  {
                     PromptControl.getInstance().autoDestroyText("指令不规范");
                     return;
                  }
                  _loc2_.changeMask(param1);
                  break;
               case 1:
                  if(param1.length < 5)
                  {
                     PromptControl.getInstance().autoDestroyText("指令不规范");
                     return;
                  }
                  _loc2_.changePicPosition(param1);
            }
         }
      }
      
      public static function sendUnicomRate(param1:Array) : void
      {
         UnicomRateCount.GetInstance().SendNetErrorLog(int(param1[1]));
      }
      
      private static function receiveWaveMsg(param1:Array) : void
      {
         MapControl.getInstance().mapData.isTDInstance = true;
         MapControl.getInstance().mapData.TDMonsterWave = 8;
      }
      
      private static function setMoveStep(param1:Array) : void
      {
         MiniGameModule.getInstance().changeMaxStep(int(param1[1]));
      }
      
      private static function setDebugText(param1:Array) : void
      {
         LoadingConf.g_showDebugText = !LoadingConf.g_showDebugText;
      }
      
      private static function setKeyTime(param1:Array) : void
      {
         KeyControl.waitingTime = int(param1[1]);
         PromptControl.getInstance().autoDestroyText("修改数值成功");
      }
      
      private static function clearCache() : void
      {
         CacheData.getInstance().hasShowMoon = false;
         CacheData.getInstance().tenguStoryIndex = 0;
      }
      
      private static function setDelayTime(param1:Array) : void
      {
         NetGameControl.delay_const = int(param1[1]);
      }
      
      private static function openLoadInfo(param1:Array) : void
      {
         LoadStatistic.openPanel();
      }
      
      private static function closeLoadInfo(param1:Array) : void
      {
         LoadStatistic.closePanel();
      }
      
      private static function copyLoadInfo(param1:Array) : void
      {
         LoadStatistic.copyInfo();
      }
      
      private static function requestEnterRoom(param1:Array) : void
      {
         var _loc2_:String = "";
         if(param1[2])
         {
            _loc2_ = param1[2];
         }
         RoomControl.getInstance().requestEnterRoom(int(param1[1]),_loc2_);
      }
      
      private static function requestCreateRoom(param1:Array) : void
      {
         var _loc2_:String = "";
         if(param1[3])
         {
            _loc2_ = param1[3];
         }
         RoomControl.getInstance().requestCreatRoom(int(param1[1]),String(param1[2]),_loc2_);
      }
      
      private static function requestSpeedCompeteHistory(param1:Array) : void
      {
         var _loc2_:String = SpeedRankDataControl.getInstance().showSpeedCompeteDataStr();
         System.setClipboard(_loc2_);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("RECIVE_TEXT_MSG",_loc2_));
      }
      
      private static function showLine(param1:Array) : void
      {
         var _loc2_:String = "当前:" + ServerList.lineId + " 初始:" + ServerList.origionLine;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("RECIVE_TEXT_MSG",_loc2_));
      }
      
      private static function setSuit(param1:Array) : void
      {
         GameData.me.suitBodyId = int(param1[1]);
      }
      
      private static function finishMissionLine(param1:Array) : void
      {
         DataMissionControl.getInstance().receiveCompletedLine(param1.slice(1,100));
         Global.g_LocalEvents.dispatchEvent(new GameEvent("MISSION_CHANGE"));
      }
      
      private static function setEffectNum(param1:Array) : void
      {
         HitEffectControl.MAX_COUNT_IN_ONE_REGION = int(param1[1]);
      }
      
      private static function setRequestFriListCD(param1:Array) : void
      {
         SocialControl.REQUEST_COOL_DOWN = int(param1[1]);
      }
      
      private static function sendMsg(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(!Msg[String(param1[1])])
         {
            PromptControl.getInstance().autoDestroyText("协议不存在");
         }
         var _loc3_:ByteArray = BufferFactory.createBufferEx(Msg[String(param1[1])]);
         _loc2_ = 2;
         while(_loc2_ < param1.length)
         {
            _loc3_.writeInt(int(param1[_loc2_]));
            _loc2_++;
         }
         SendData.sendGameData(_loc3_);
      }
      
      private static function sendMsgComplex(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(!Msg[String(param1[1])])
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("协议不存在");
         }
         if(param1.length % 2 == 1)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("参数必须由类型+数值组成");
         }
         var _loc4_:ByteArray = BufferFactory.createBufferEx(Msg[String(param1[1])]);
         try
         {
            _loc2_ = 2;
            while(_loc2_ < param1.length)
            {
               _loc3_ = param1[_loc2_];
               _loc2_++;
               switch(_loc3_)
               {
                  case "int":
                     _loc4_.writeInt(param1[_loc2_]);
                     break;
                  case "short":
                     _loc4_.writeShort(param1[_loc2_]);
                     break;
                  case "byte":
                     _loc4_.writeByte(param1[_loc2_]);
                     break;
                  case "boolean":
                     _loc4_.writeBoolean(param1[_loc2_]);
                     break;
                  case "string":
                     _loc4_.writeUTF(param1[_loc2_]);
                     break;
                  case "uint":
                     _loc4_.writeUnsignedInt(param1[_loc2_]);
               }
               _loc2_++;
            }
            SendData.sendGameData(_loc4_);
         }
         catch(e:Error)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("参数写错了");
         }
      }
      
      private static function getPassExp(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:PassData = null;
         if(param1.length < 2)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请输入想统计的副本");
            return;
         }
         _loc3_ = 1;
         while(_loc3_ < param1.length)
         {
            _loc2_ = int(param1[_loc3_]);
            _loc4_ = GameData.g_passKeyBox.getValue(_loc2_);
            _loc3_++;
         }
      }
      
      private static function printCfg(param1:Array) : void
      {
         var _loc2_:String = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc3_:String = null;
         var _loc4_:Object = null;
         if(param1[1])
         {
            _loc2_ = param1[1];
            _loc5_ = Global.g_ResourcesManager.getResXMLObject(_loc2_);
            if(!_loc5_)
            {
               PromptControl.getInstance().debugText(_loc2_ + " 不存在",1);
               return;
            }
            _loc3_ = "";
            for each(_loc6_ in _loc5_)
            {
               for each(_loc4_ in _loc6_)
               {
                  _loc3_ += _loc4_.toString() + " ";
               }
               _loc3_ += "\n";
            }
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("RECIVE_TEXT_MSG",_loc3_));
         }
      }
      
      private static function sendMsgChangeTravler(param1:Array) : void
      {
         if(param1[1])
         {
            TravelerControll.instance.iShieldVal1 = Number(param1[1]);
         }
         if(param1[2])
         {
            TravelerControll.instance.iShieldVal2 = Number(param1[2]);
         }
      }
   }
}

