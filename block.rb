class Block
  attr_reader :index, :timestamp, :transactions,
              :transactions_count, :previous_hash,
              :nonce, :hash , :creator

  def initialize(index,transactions, previous_hash,creator)
    @index         		 	 = index
    @timestamp      	 	 = Time.now
    @transactions 	 		 = transactions
    @transactions_count  = transactions.size
    @previous_hash 		 	 = previous_hash
    @nonce, @hash  		 	 = compute_hash_with_proof_of_work
    @creator             = creator
  end

  def compute_hash_with_proof_of_work(difficulty="00000")
    nonce = 0
    loop do
      hash = calc_hash_with_nonce(nonce)
      if hash.start_with?(difficulty)
        return [nonce, hash]
      else
        nonce +=1
      end
    end
  end

  def calc_hash_with_nonce(nonce=0)
    sha = Digest::SHA256.new
    sha.update( nonce.to_s +
                  @index.to_s +
                  @timestamp.to_s +
                  @transactions.to_s +
                  @transactions_count.to_s +
                  @previous_hash )
    sha.hexdigest
  end

  def self.first( *transactions )    
    Block.new( 0, transactions, "0", "Hugo_Thibault_Jorge_Fernandez" )
  end


  def self.next( previous, transactions )
    Block.new( previous.index+1, transactions, previous.hash, previous.creator )
  end

end