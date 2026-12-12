package func.passTitle.protocal
{
   import data.GameData;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import func.passTitle.PassTitleControl;
   import func.yecha.data.YechaTittleConfigData;
   import func.yecha.data.YechaTittleConfigDataItem;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.DateManage;
   import utils.HashMap;
   
   public class PassTitleCallback
   {
      
      public function PassTitleCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5570,OnTittleData);
         Gateway.register(5572,OnPutOnRecievePassTitle);
         Gateway.register(5574,OnPut0ffRecievePassTitle);
      }
      
      private static function OnTittleData(param1:ByteArray) : void
      {
         var _loc16_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         _loc5_ = 0;
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:Array = [];
         var _loc15_:HashMap = new HashMap();
         var _loc11_:Array = [];
         var _loc12_:Array = [];
         var _loc13_:int = DateManage.getInstance().getTime().time / 1000;
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc16_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc2_.push(_loc16_);
            if(_loc10_ > 0)
            {
               _loc7_ = Math.floor((_loc10_ - 5) / 86400) + 1;
               _loc15_.put(_loc16_,_loc7_);
            }
            _loc6_++;
         }
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc16_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc11_.push(_loc16_);
            _loc5_++;
         }
         var _loc14_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc5_ = 0;
         while(_loc5_ < _loc14_)
         {
            _loc16_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc12_.push(_loc16_);
            _loc5_++;
         }
         PassTitleControl.getInstance().m_titleId1 = _loc9_;
         PassTitleControl.getInstance().m_titleId2 = _loc8_;
         PassTitleControl.getInstance().pos1 = _loc9_;
         PassTitleControl.getInstance().pos2 = _loc8_;
         PassTitleControl.getInstance().ownTitleArray = _loc2_;
         PassTitleControl.getInstance().overTitleArray = _loc11_;
         PassTitleControl.getInstance().activityTitleArray = _loc12_;
         PassTitleControl.getInstance().m_titleTimeHash = _loc15_;
         PassTitleControl.getInstance().updatePanel();
      }
      
      private static function OnPutOnRecievePassTitle(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功穿上");
               PassTitleControl.getInstance().updatePanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("您还未拥有该称号");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("该武魂无法穿戴专属称号");
         }
      }
      
      private static function OnPut0ffRecievePassTitle(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功脱下");
               PassTitleControl.getInstance().updatePanel();
               return;
            default:
               PromptControl.getInstance().autoDestroyText("设置失败");
               return;
         }
      }
      
      private static function OnMsgRecievePassTitle(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("设置成功");
               return;
            default:
               PromptControl.getInstance().autoDestroyText("设置失败");
               return;
         }
      }
      
      private static function OnRecvPassTittleData(param1:ByteArray) : void
      {
         var _loc8_:YechaTittleConfigDataItem = null;
         var _loc6_:int = 0;
         var _loc4_:uint = 0;
         var _loc3_:Dictionary = new Dictionary();
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:int = int(GameData.me.curPassTitle);
         var _loc2_:YechaTittleConfigDataItem = YechaTittleConfigData.getInstance().getByTittle(_loc7_);
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = uint(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc3_[_loc4_] = 1;
            _loc8_ = YechaTittleConfigData.getInstance().getByTittle(_loc4_);
            if(_loc8_ != null)
            {
               if(_loc2_ == null || _loc8_.score > _loc2_.score)
               {
                  _loc7_ = int(_loc4_);
                  _loc2_ = YechaTittleConfigData.getInstance().getByTittle(_loc7_);
               }
            }
            _loc6_++;
         }
         if(_loc7_ != GameData.me.curPassTitle)
         {
            GameData.me.curPassTitle = _loc7_;
         }
      }
   }
}

