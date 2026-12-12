package control.load
{
   import cfg.*;
   import control.DelayManage;
   import control.TweenControl;
   import control.load.data.*;
   import control.load.msg.AbsProxyMsg;
   import control.particle.*;
   import flash.display.*;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import flash.media.Sound;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.Endian;
   import utils.HashMap;
   import utils.fontStyleFormat.FontStyleReader;
   
   public class ResManager extends EventDispatcher implements IResourceHolder
   {
      
      private static const PACKAGE_STR:String = "control.load.ResManager";
      
      private var m_xmlCfgList:HashMap;
      
      private var m_xmlLinkList:HashMap;
      
      private var m_swfLinkList:HashMap;
      
      private var m_xmlDataList:HashMap;
      
      private var m_txtDataList:HashMap;
      
      private var m_byteDataList:HashMap;
      
      private var m_localResourceList:Dictionary;
      
      private var m_swfDataList:Dictionary;
      
      private var m_nowUseIDList:Array = new Array();
      
      private var m_nowNumIndex:int = 0;
      
      private var bitmapDataDic:Dictionary;
      
      private var mapDataDic:Dictionary;
      
      private var monsterBitmapDatas:Dictionary = new Dictionary();
      
      private var npcBitmapDatas:Dictionary = new Dictionary();
      
      private var skillBitmapDatas:Dictionary = new Dictionary();
      
      private var itemBitmapDatas:Dictionary = new Dictionary();
      
      private var releaseDic:Dictionary = new Dictionary();
      
      private var maxMemoryMB:int = 100;
      
      private var xmlSeachBA:ByteArray = new ByteArray();
      
      private var xmlDataBA:ByteArray = new ByteArray();
      
      private var xmlSeachedDic:Dictionary = new Dictionary();
      
      private var m_soundDic:Dictionary = new Dictionary();
      
      private var m_loadedRes:Dictionary = new Dictionary();
      
      public function ResManager()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.m_xmlLinkList = new HashMap();
         this.m_swfLinkList = new HashMap();
         this.m_xmlDataList = new HashMap();
         this.m_localResourceList = new Dictionary();
         this.m_swfDataList = new Dictionary();
         this.m_xmlCfgList = new HashMap();
         this.m_txtDataList = new HashMap();
         this.m_byteDataList = new HashMap();
         this.bitmapDataDic = new Dictionary();
         this.mapDataDic = new Dictionary();
         this.releaseDic[constCFG.PROXY_RESOURCE_MAP_ITEM] = this.itemBitmapDatas;
         this.releaseDic[constCFG.PROXY_RESOURCE_ITEM] = this.itemBitmapDatas;
         this.releaseDic[constCFG.PROXY_RESOURCE_SKILL] = this.itemBitmapDatas;
         this.releaseDic[constCFG.PROXY_RESOURCE_SHOOT_ITEM] = this.itemBitmapDatas;
         this.releaseDic[constCFG.PROXY_RESOURCE_NPC] = this.npcBitmapDatas;
         this.releaseDic[constCFG.PROXY_RESOURCE_MONSTER] = this.monsterBitmapDatas;
      }
      
      public function parseMap(param1:ByteArray) : void
      {
         param1.uncompress();
         param1.endian = Endian.BIG_ENDIAN;
         while(param1.length > param1.position + 1)
         {
            this.readMapData(param1);
         }
      }
      
      public function parseFontCSS(param1:ByteArray) : void
      {
         FontStyleReader.read(param1);
      }
      
      private function readMapData(param1:ByteArray) : void
      {
         var _loc2_:LoadTransportData = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:ByteArray = new ByteArray();
         param1.readBytes(_loc4_,0,_loc3_);
         _loc4_.position = 0;
         var _loc5_:int = _loc4_.readInt();
         var _loc6_:int = _loc4_.readShort();
         var _loc7_:int = _loc4_.readShort();
         var _loc8_:int = _loc4_.readShort();
         var _loc9_:Array = [];
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            _loc2_ = new LoadTransportData();
            _loc2_.gridX = _loc4_.readShort();
            _loc2_.gridY = _loc4_.readShort();
            _loc2_.id = _loc4_.readInt();
            _loc9_.push(_loc2_);
            _loc10_++;
         }
         var _loc11_:ByteArray = new ByteArray();
         _loc4_.readBytes(_loc11_,0,_loc4_.length - _loc4_.position);
         var _loc12_:LoadMapData = new LoadMapData();
         _loc12_.height = _loc7_;
         _loc12_.width = _loc6_;
         _loc12_.id = _loc5_;
         _loc12_.transprorts = _loc9_;
         _loc12_.blocks = _loc11_;
         this.mapDataDic[_loc5_] = _loc12_;
      }
      
      public function getLoadMapData(param1:int) : LoadMapData
      {
         return this.mapDataDic[param1];
      }
      
      public function getResTXT(param1:String) : String
      {
         return this.m_txtDataList.getValue(param1);
      }
      
      public function loadingBitmap(param1:String, param2:IResetResource) : void
      {
         if(Boolean(this.bitmapDataDic[param1]) || Boolean(this.m_swfDataList[param1]))
         {
            DelayManage.getInstance().tweenControl = TweenControl.getInstance();
            DelayManage.getInstance().doDelay(30,this.delayResetResource,param2);
            return;
         }
         var _loc3_:String = param1;
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_UI,param1,param2,_loc3_);
      }
      
      public function getResForBitmap(param1:String, param2:int = 1, param3:IResetResource = null, param4:* = null, param5:int = 0) : BitmapData
      {
         var _loc6_:BitmapData = null;
         var _loc7_:Class = null;
         var _loc8_:Class = null;
         var _loc9_:BitmapData = this.bitmapDataDic[param1];
         if(_loc9_ != null)
         {
            return _loc9_;
         }
         if(!this.m_swfDataList[param1])
         {
            if(param4 == null)
            {
               param4 = param1;
            }
            ProxyMsgControl.getInstance().sendProxyMsg(param2,param1,param3,param4,param5);
            LoadStatistic.pushLoadInfo(param1,LoadStatistic.TYPE_BITMAP);
            return this.getProxyImageByType(param2);
         }
         _loc7_ = this.m_swfDataList[param1];
         _loc8_ = this.m_swfDataList[param1 + "_alpha"];
         if(Boolean(_loc8_))
         {
            _loc9_ = this.copyAlphaFromOtherImage(_loc7_,_loc8_);
         }
         else
         {
            _loc9_ = new _loc7_(1,1);
         }
         if(this.releaseDic[param2] != null)
         {
            this.releaseDic[param2][param1] = _loc9_;
         }
         this.bitmapDataDic[param1] = _loc9_;
         return _loc9_;
      }
      
      public function onSwitchMap() : void
      {
         this.releaseMemory(this.monsterBitmapDatas);
         this.releaseMemory(this.npcBitmapDatas);
         this.releaseMemory(this.itemBitmapDatas);
      }
      
      private function releaseMemory(param1:Dictionary) : void
      {
         var _loc2_:BitmapData = null;
         var _loc3_:String = null;
         for(_loc3_ in param1)
         {
            _loc2_ = this.bitmapDataDic[_loc3_];
            _loc2_.dispose();
            delete this.bitmapDataDic[_loc3_];
            delete param1[_loc3_];
         }
      }
      
      private function caculateMemoryMB() : int
      {
         var _loc1_:BitmapData = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this.bitmapDataDic)
         {
            _loc2_ += _loc1_.width * _loc1_.height;
         }
         return _loc2_ / 256;
      }
      
      private function copyAlphaFromOtherImage(param1:Class, param2:Class) : BitmapData
      {
         var _loc3_:BitmapData = new param1(1,1) as BitmapData;
         var _loc4_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height,true);
         var _loc5_:BitmapData = new param2(1,1) as BitmapData;
         _loc4_.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
         _loc4_.copyChannel(_loc5_,_loc5_.rect,new Point(0,0),BitmapDataChannel.RED,BitmapDataChannel.ALPHA);
         _loc3_.dispose();
         _loc5_.dispose();
         return _loc4_;
      }
      
      private function getProxyImageByType(param1:int) : BitmapData
      {
         if(param1 == constCFG.PROXY_RESOURCE_ICON)
         {
            return this.getResForBitmap("SJ_Common_ProxyIcon");
         }
         if(param1 == constCFG.PROXY_RESOURCE_SOUL_SMALL_AVATAR)
         {
            return this.getResForBitmap("SJ_Soul_AvatarProxy");
         }
         if(param1 == constCFG.PROXY_RESOURCE_AVATAR_NPC)
         {
            return null;
         }
         return null;
      }
      
      public function hasRes(param1:String) : Boolean
      {
         if(this.bitmapDataDic[param1] != null)
         {
            return true;
         }
         if(this.m_swfDataList[param1] != null)
         {
            return true;
         }
         return false;
      }
      
      public function deleteRes(param1:String) : void
      {
         this.removeRes(param1);
         delete this.m_swfDataList[param1];
      }
      
      public function removeRes(param1:String) : void
      {
         var _loc2_:BitmapData = this.bitmapDataDic[param1];
         if(Boolean(_loc2_))
         {
            _loc2_.dispose();
            delete this.bitmapDataDic[param1];
         }
      }
      
      public function putRes(param1:String, param2:Class) : void
      {
         this.m_swfDataList[param1] = param2;
      }
      
      public function putResBitmapData(param1:String, param2:BitmapData) : void
      {
         this.bitmapDataDic[param1] = param2;
      }
      
      public function loadLocalConfigXML() : void
      {
      }
      
      public function parseConfigXML(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc3_:ByteArray = null;
         var _loc4_:ByteArray = null;
         var _loc6_:String = null;
         var _loc7_:XML = null;
         var _loc8_:int = 0;
         param1.uncompress();
         var _loc5_:int = param1.readInt();
         if(param2 == false)
         {
            param1.readBytes(this.xmlSeachBA,0,_loc5_);
            param1.readBytes(this.xmlDataBA,0,param1.bytesAvailable);
         }
         else
         {
            _loc3_ = new ByteArray();
            _loc4_ = new ByteArray();
            param1.readBytes(_loc3_,0,_loc5_);
            param1.readBytes(_loc4_,0,param1.bytesAvailable);
            _loc3_.position = 0;
            _loc8_ = -1;
            while(_loc3_.position < _loc3_.length)
            {
               _loc6_ = _loc3_.readUTF();
               _loc8_ = _loc3_.readInt();
               _loc4_.position = _loc8_;
               if(_loc6_.indexOf("_object") == -1)
               {
                  _loc7_ = XML(_loc4_.readObject());
                  this.m_xmlCfgList.put(_loc6_.toLowerCase(),_loc7_);
               }
               else
               {
                  this.m_xmlCfgList.put(_loc6_.toLowerCase(),_loc4_.readObject());
               }
            }
         }
      }
      
      public function getResXML(param1:String) : XML
      {
         var _loc2_:int = 0;
         param1 = param1.toLowerCase();
         var _loc3_:XML = this.m_xmlCfgList.getValue(param1);
         if(_loc3_ == null)
         {
            _loc2_ = this.getXMLDataIndex(param1);
            if(_loc2_ != -1)
            {
               this.xmlDataBA.position = _loc2_;
               _loc3_ = XML(this.xmlDataBA.readObject());
               this.m_xmlCfgList.put(param1,_loc3_);
            }
         }
         return _loc3_;
      }
      
      public function getResXMLObject(param1:String) : Object
      {
         var _loc2_:int = 0;
         param1 = param1.toLowerCase();
         param1 += "_object";
         var _loc3_:Object = this.m_xmlCfgList.getValue(param1);
         if(_loc3_ == null)
         {
            _loc2_ = this.getXMLDataIndex(param1);
            if(_loc2_ != -1)
            {
               this.xmlDataBA.position = _loc2_;
               _loc3_ = this.xmlDataBA.readObject();
               this.m_xmlCfgList.put(param1,_loc3_);
            }
         }
         return _loc3_;
      }
      
      private function getXMLDataIndex(param1:String) : int
      {
         var _loc2_:String = null;
         if(this.xmlSeachedDic[param1] != null)
         {
            return this.xmlSeachedDic[param1];
         }
         this.xmlSeachBA.position = 0;
         var _loc3_:int = -1;
         while(this.xmlSeachBA.position < this.xmlSeachBA.length)
         {
            _loc2_ = this.xmlSeachBA.readUTF().toLowerCase();
            if(_loc2_ == param1)
            {
               _loc3_ = this.xmlSeachBA.readInt();
               this.xmlSeachedDic[_loc2_] = _loc3_;
               return _loc3_;
            }
            _loc3_ = this.xmlSeachBA.readInt();
            this.xmlSeachedDic[_loc2_] = _loc3_;
         }
         return -1;
      }
      
      public function getResForDisObj(param1:String) : DisplayObject
      {
         var name:String = param1;
         var t_Class:* = undefined;
         var t_obj:* = undefined;
         try
         {
            t_Class = this.m_swfDataList[name];
            t_obj = new t_Class();
         }
         catch(e:Error)
         {
         }
         return t_obj as DisplayObject;
      }
      
      public function getSimpleButton(param1:String) : SimpleButton
      {
         var name:String = param1;
         var t_Class:* = undefined;
         var t_obj:* = undefined;
         try
         {
            t_Class = this.m_swfDataList[name];
            t_obj = new t_Class();
         }
         catch(e:Error)
         {
         }
         return t_obj as SimpleButton;
      }
      
      public function putSound(param1:String, param2:Sound) : void
      {
         this.m_soundDic[param1] = param2;
      }
      
      public function loadingSound(param1:String, param2:* = null) : void
      {
         if(this.m_soundDic[param1] is Sound)
         {
            return;
         }
         if(param2 == null)
         {
            param2 = param1;
         }
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_SOUND,param1,null,param2,0,AbsProxyMsg.RESOURCE_TYPE_SOUND);
      }
      
      public function loadingSwf(param1:String, param2:IResetResource) : void
      {
         LoadStatistic.pushLoadInfo(param1,LoadStatistic.TYPE_SWF);
         if(Boolean(this.m_loadedRes[param1]))
         {
            DelayManage.getInstance().tweenControl = TweenControl.getInstance();
            DelayManage.getInstance().doDelay(30,this.delayResetResource,param2);
            return;
         }
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_ACTIVITY,param1,param2,null,0,AbsProxyMsg.RESOURCE_TYPE_ACTIVITY);
      }
      
      private function delayResetResource(param1:IResetResource) : void
      {
         param1.resetResource(null);
      }
      
      public function onSwfLoadingCompleted(param1:String) : void
      {
         this.m_loadedRes[param1] = true;
      }
      
      public function loadingModule(param1:String, param2:IResetResource) : void
      {
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_MODULE,param1,param2,null,0,AbsProxyMsg.RESOURCE_TYPE_MODULE);
      }
      
      public function loadingMiniGame(param1:String, param2:IResetResource) : void
      {
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_MINIGAME,param1,param2,null,0,AbsProxyMsg.RESOURCE_TYPE_MINIGAME);
      }
      
      public function getSound(param1:String, param2:IResetResource = null, param3:* = null, param4:int = 0) : Sound
      {
         if(Boolean(this.m_soundDic[param1]))
         {
            return this.m_soundDic[param1] as Sound;
         }
         if(param3 == null)
         {
            param3 = param1;
         }
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_RESOURCE_SOUND,param1,param2,param3,param4,AbsProxyMsg.RESOURCE_TYPE_SOUND);
         return null;
      }
      
      public function getRandomImg(param1:DataEmitter) : BitmapData
      {
         var _loc2_:int = param1.images.length * Math.random();
         var _loc3_:String = param1.images[_loc2_];
         return this.getResForBitmap(_loc3_);
      }
      
      public function putLocalResource(param1:String, param2:Object) : void
      {
         this.m_localResourceList[param1] = param2;
      }
      
      public function loadLocalResource(param1:String) : void
      {
         if(Boolean(this.m_localResourceList[param1]))
         {
            return;
         }
         this.getLocalResource(param1);
      }
      
      public function getLocalResource(param1:String, param2:IResetResource = null, param3:* = null) : *
      {
         if(Boolean(this.m_localResourceList[param1]))
         {
            return this.m_localResourceList[param1];
         }
         if(param3 == null)
         {
            param3 = param1;
         }
         ProxyMsgControl.getInstance().sendProxyMsg(constCFG.PROXY_LOCAL,param1,param2,param3,0,AbsProxyMsg.RESOURCE_LOCAL_SOUND);
         return null;
      }
   }
}

