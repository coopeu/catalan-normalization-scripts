#!/usr/bin/env ruby
# frozen_string_literal: true

CATALAN_CHARS = {
  # Ce trencada
  'ç' => 'c', 'Ç' => 'C',
  # A variants
  'à' => 'a', 'á' => 'a', 'â' => 'a', 'ä' => 'a', 'ã' => 'a',
  'À' => 'A', 'Á' => 'A', 'Â' => 'A', 'Ä' => 'A', 'Ã' => 'A',
  # E variants
  'è' => 'e', 'é' => 'e', 'ê' => 'e', 'ë' => 'e',
  'È' => 'E', 'É' => 'E', 'Ê' => 'E', 'Ë' => 'E',
  # I variants
  'ì' => 'i', 'í' => 'i', 'î' => 'i', 'ï' => 'i',
  'Ì' => 'I', 'Í' => 'I', 'Î' => 'I', 'Ï' => 'I',
  # O variants
  'ò' => 'o', 'ó' => 'o', 'ô' => 'o', 'ö' => 'o', 'õ' => 'o',
  'Ò' => 'O', 'Ó' => 'O', 'Ô' => 'O', 'Ö' => 'O', 'Õ' => 'O',
  # U variants
  'ù' => 'u', 'ú' => 'u', 'û' => 'u', 'ü' => 'u',
  'Ù' => 'U', 'Ú' => 'U', 'Û' => 'U', 'Ü' => 'U',
  # Spanish ñ
  'ñ' => 'n', 'Ñ' => 'N',
  # Catalan punt volat (l·l)
  '·' => '-', '•' => '-'
}.freeze

def normalize_catalan(text)
  result = text.dup
  CATALAN_CHARS.each { |from, to| result.gsub!(from, to) }
  result.downcase
end

input = if ARGV.any?
          ARGV.join(' ')
        else
          STDIN.read
        end

if input.nil? || input.strip.empty?
  warn 'Usage: normalize_catalan.rb "Text"  OR  echo "Text" | normalize_catalan.rb'
  exit 1
end

puts normalize_catalan(input)
