package newFunc.redPacket
{
   import flash.display.MovieClip;
   
   public class RedPacketSendList
   {
      
      private var m_content:MovieClip;
      
      private var m_list:Array;
      
      private var m_redPacketVec:Vector.<RedPacketSendGrid>;
      
      private var m_mcNoRedPacket:MovieClip;
      
      public function RedPacketSendList(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc2_:RedPacketSendGrid = null;
         var _loc1_:int = 0;
         m_redPacketVec = new Vector.<RedPacketSendGrid>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            _loc2_ = new RedPacketSendGrid(_loc1_,m_content["fla_mcRedPacket" + _loc1_]);
            m_redPacketVec.push(_loc2_);
            _loc1_++;
         }
         m_mcNoRedPacket = this.m_content["fla_mcNoRedPacket"];
         m_mcNoRedPacket.visible = false;
      }
      
      public function refresh(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            _grid = new RedPacketSendGrid(_loc2_,m_content["fla_mcRedPacket" + _loc2_]);
            m_redPacketVec[_loc2_].setData(param1[_loc2_]);
            _loc2_++;
         }
         m_mcNoRedPacket.visible = param1.length == 0;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

